/**
 * Notificaciones dentro de la app (seguidores, me gusta, comentarios...).
 * Se guardan en la base y se avisan en vivo por Socket.IO a `user:<id>`.
 */
const { Notification, User } = require('../../models');
const logger = require('../../utils/logger');

const TEXT = {
    follow: (name) => ({ title: 'Nuevo seguidor', message: `${name} empezó a seguirte` }),
    like: (name) => ({ title: 'Nuevo me gusta', message: `A ${name} le gustó tu publicación` }),
    comment: (name) => ({ title: 'Nuevo comentario', message: `${name} comentó tu publicación` }),
    comment_like: (name) => ({ title: 'Nuevo me gusta', message: `A ${name} le gustó tu comentario` }),
    message: (name) => ({ title: 'Nuevo mensaje', message: `${name} te envió un mensaje` }),
    system: () => ({ title: 'Nexus', message: '' }),
};

/** Forma que lee la app. */
function present(n) {
    const sender = n.sender || {};
    const name = sender.username || 'Alguien';
    const text = (TEXT[n.type] || TEXT.system)(name);
    return {
        id: n.id,
        userId: n.recipientId,
        type: n.type,
        title: text.title,
        message: text.message,
        actorId: n.senderId,
        actorName: sender.username || null,
        actorAvatar: sender.avatarUrl || null,
        targetId: n.postId || null,
        createdAt: n.createdAt,
        isRead: n.read,
    };
}

const withSender = { model: User, as: 'sender', attributes: ['id', 'username', 'avatarUrl'] };

/**
 * Crea y avisa una notificación. Nunca a uno mismo. No rompe la acción que
 * la originó si falla.
 * @param {{ recipientId: string, senderId: string, type: string, postId?: string }} data
 */
async function notify({ recipientId, senderId, type, postId = null }) {
    if (!recipientId || recipientId === senderId) return null;
    try {
        const created = await Notification.create({ recipientId, senderId, type, postId, read: false });
        const full = await Notification.findByPk(created.id, { include: [withSender] });
        const payload = present(full);
        try {
            const { getIO } = require('../../config/socket');
            getIO().to(`user:${recipientId}`).emit('notification:new', payload);
        } catch {
            // Socket.IO no iniciado (tests o tareas): basta con guardarla.
        }
        return payload;
    } catch (error) {
        logger.error(`[NotificationService] No se pudo crear: ${error.message}`);
        return null;
    }
}

async function list(userId, { limit = 20, offset = 0 } = {}) {
    const rows = await Notification.findAll({
        where: { recipientId: userId },
        include: [withSender],
        order: [['createdAt', 'DESC']],
        limit,
        offset,
    });
    return rows.map(present);
}

async function markAsRead(notificationId, userId) {
    const [count] = await Notification.update({ read: true }, { where: { id: notificationId, recipientId: userId } });
    return count > 0;
}

async function markAllAsRead(userId) {
    const [count] = await Notification.update({ read: true }, { where: { recipientId: userId, read: false } });
    return count;
}

async function remove(notificationId, userId) {
    const count = await Notification.destroy({ where: { id: notificationId, recipientId: userId } });
    return count > 0;
}

async function unreadCount(userId) {
    return Notification.count({ where: { recipientId: userId, read: false } });
}

module.exports = { notify, list, markAsRead, markAllAsRead, remove, unreadCount, present };
