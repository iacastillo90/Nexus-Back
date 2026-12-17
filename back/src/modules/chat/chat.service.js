/**
 * Chats uno a uno: conversaciones, mensajes y no leídos.
 * Solo los participantes pueden ver o escribir en una conversación.
 */
const { Op, QueryTypes } = require('sequelize');
const {
    sequelize, Conversation, ConversationParticipant, Message, User,
} = require('../../models');
const { NotFoundError, ForbiddenError, ValidationError } = require('../../utils/errors');
const { isBlocked } = require('../social/social.service');
const presence = require('../communications/presence.service');

const USER_ATTRS = ['id', 'username', 'avatarUrl'];

async function assertParticipant(conversationId, userId) {
    const row = await ConversationParticipant.findOne({ where: { conversationId, userId } });
    if (!row) throw new NotFoundError('Conversación no encontrada.');
    return row;
}

/** Ids de los demás participantes. */
async function partnersOf(conversationId, userId) {
    const rows = await ConversationParticipant.findAll({
        where: { conversationId, userId: { [Op.ne]: userId } }, attributes: ['userId'],
    });
    return rows.map((r) => r.userId);
}

/** Ids de todas las personas con las que el usuario tiene chat. */
async function contactsOf(userId) {
    const rows = await sequelize.query(
        `SELECT DISTINCT other.user_id AS userId
           FROM conversation_participants me
           JOIN conversation_participants other
             ON other.conversation_id = me.conversation_id AND other.user_id <> me.user_id
          WHERE me.user_id = :userId`,
        { replacements: { userId }, type: QueryTypes.SELECT },
    );
    return rows.map((r) => r.userId);
}

function presentMessage(m) {
    const sender = m.sender || {};
    return {
        id: m.id,
        conversationId: m.conversationId,
        senderId: m.senderId,
        senderName: sender.username || '',
        senderAvatar: sender.avatarUrl || null,
        content: m.content,
        type: 'text',
        timestamp: m.createdAt,
        isRead: Boolean(m.isRead),
        isSent: true,
    };
}

/** Busca o crea el chat entre dos personas. */
async function openConversation(userId, recipientId) {
    if (userId === recipientId) throw new ValidationError('No puedes abrir un chat contigo mismo.');
    const recipient = await User.findOne({ where: { id: recipientId, isActive: true }, attributes: USER_ATTRS });
    if (!recipient) throw new NotFoundError('Usuario no encontrado.');
    if (await isBlocked(userId, recipientId)) throw new ForbiddenError('No puedes escribir a esta cuenta.');

    const [existing] = await sequelize.query(
        `SELECT a.conversation_id AS id
           FROM conversation_participants a
           JOIN conversation_participants b ON b.conversation_id = a.conversation_id
          WHERE a.user_id = :userId AND b.user_id = :recipientId
            AND (SELECT COUNT(*) FROM conversation_participants c WHERE c.conversation_id = a.conversation_id) = 2
          LIMIT 1`,
        { replacements: { userId, recipientId }, type: QueryTypes.SELECT },
    );

    let conversationId = existing && existing.id;
    if (!conversationId) {
        conversationId = await sequelize.transaction(async (transaction) => {
            const conv = await Conversation.create({}, { transaction });
            await ConversationParticipant.bulkCreate([
                { conversationId: conv.id, userId },
                { conversationId: conv.id, userId: recipientId },
            ], { transaction });
            return conv.id;
        });
    }
    return (await listConversations(userId, { only: conversationId }))[0];
}

/** Chats del usuario con el último mensaje y los no leídos. */
async function listConversations(userId, { only = null, limit = 50, offset = 0 } = {}) {
    const rows = await sequelize.query(
        `SELECT me.conversation_id AS id, me.last_read_at AS lastReadAt,
                other.user_id AS participantId, u.username AS participantName, u.avatar_url AS participantAvatar,
                lm.content AS lastMessage, lm.created_at AS lastMessageTime,
                (SELECT COUNT(*) FROM messages m
                  WHERE m.conversation_id = me.conversation_id AND m.sender_id <> :userId
                    AND (me.last_read_at IS NULL OR m.created_at > me.last_read_at)) AS unreadCount
           FROM conversation_participants me
           JOIN conversation_participants other
             ON other.conversation_id = me.conversation_id AND other.user_id <> me.user_id
           JOIN users u ON u.id = other.user_id
           LEFT JOIN messages lm ON lm.id = (
                SELECT m2.id FROM messages m2 WHERE m2.conversation_id = me.conversation_id
                 ORDER BY m2.created_at DESC LIMIT 1)
          WHERE me.user_id = :userId ${only ? 'AND me.conversation_id = :only' : ''}
          ORDER BY COALESCE(lm.created_at, me.created_at) DESC
          LIMIT :limit OFFSET :offset`,
        { replacements: { userId, only, limit, offset }, type: QueryTypes.SELECT },
    );
    return Promise.all(rows.map(async (r) => ({
        id: r.id,
        participantId: r.participantId,
        participantName: r.participantName,
        participantAvatar: r.participantAvatar,
        lastMessage: r.lastMessage,
        lastMessageTime: r.lastMessageTime,
        unreadCount: Number(r.unreadCount),
        isOnline: await presence.isUserOnline(r.participantId),
    })));
}

/** Mensajes, del más nuevo al más viejo según offset. */
async function listMessages(userId, conversationId, { limit, offset }) {
    await assertParticipant(conversationId, userId);
    const partners = await partnersOf(conversationId, userId);
    const partnerRead = await ConversationParticipant.findOne({
        where: { conversationId, userId: partners[0] || null }, attributes: ['lastReadAt'],
    });
    const rows = await Message.findAll({
        where: { conversationId },
        include: [{ model: User, as: 'sender', attributes: USER_ATTRS }],
        order: [['createdAt', 'DESC']],
        limit,
        offset,
    });
    const readUntil = partnerRead && partnerRead.lastReadAt ? new Date(partnerRead.lastReadAt) : null;
    return rows.reverse().map((m) => presentMessage({
        ...m.toJSON(),
        isRead: m.senderId === userId ? Boolean(readUntil && m.createdAt <= readUntil) : true,
    }));
}

async function sendMessage(userId, conversationId, content) {
    const text = typeof content === 'string' ? content.trim() : '';
    if (!text || text.length > 4000) throw new ValidationError('El mensaje debe tener entre 1 y 4000 caracteres.');
    await assertParticipant(conversationId, userId);
    const partners = await partnersOf(conversationId, userId);
    for (const p of partners) {
        if (await isBlocked(userId, p)) throw new ForbiddenError('No puedes escribir a esta cuenta.');
    }
    const created = await Message.create({ conversationId, senderId: userId, content: text });
    await ConversationParticipant.update({ lastReadAt: created.createdAt }, { where: { conversationId, userId } });
    const full = await Message.findByPk(created.id, { include: [{ model: User, as: 'sender', attributes: USER_ATTRS }] });
    return { message: presentMessage({ ...full.toJSON(), isRead: false }), partners };
}

async function markRead(userId, conversationId) {
    await assertParticipant(conversationId, userId);
    await ConversationParticipant.update({ lastReadAt: new Date() }, { where: { conversationId, userId } });
    return partnersOf(conversationId, userId);
}

/** Solo quien lo escribió puede borrarlo. */
async function deleteMessage(userId, messageId) {
    const message = await Message.findByPk(messageId);
    if (!message) throw new NotFoundError('Mensaje no encontrado.');
    if (message.senderId !== userId) throw new ForbiddenError('Solo puedes borrar tus mensajes.');
    await message.destroy();
    return { conversationId: message.conversationId, partners: await partnersOf(message.conversationId, userId) };
}

module.exports = {
    openConversation, listConversations, listMessages, sendMessage, markRead, deleteMessage,
    assertParticipant, partnersOf, contactsOf,
};
