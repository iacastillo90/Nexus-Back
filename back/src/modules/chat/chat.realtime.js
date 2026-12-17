/**
 * Eventos de chat en vivo (Socket.IO). Los nombres son los que usa la app:
 * send_message, typing_start/stop, mark_read, join/leave_conversation;
 * y del servidor: new_message, message_sent, user_typing, user_online/offline.
 */
const chat = require('./chat.service');
const notifications = require('../notifications/notification.service');
const presence = require('../communications/presence.service');
const logger = require('../../utils/logger');

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

function io() {
    try {
        return require('../../config/socket').getIO();
    } catch {
        return null;
    }
}

/** Entrega un mensaje a los demás participantes y avisa si no están conectados. */
async function deliver(message, partners) {
    const server = io();
    for (const userId of partners) {
        if (server) server.to(`user:${userId}`).emit('new_message', message);
        if (!(await presence.isUserOnline(userId))) {
            await notifications.notify({ recipientId: userId, senderId: message.senderId, type: 'message' });
        }
    }
}

function emitRead(conversationId, userId, partners) {
    const server = io();
    if (!server) return;
    for (const p of partners) server.to(`user:${p}`).emit('messages_read', { conversationId, userId });
}

function emitDeleted(conversationId, messageId, partners) {
    const server = io();
    if (!server) return;
    for (const p of partners) server.to(`user:${p}`).emit('message_deleted', { conversationId, messageId });
}

/** Avisa a sus contactos de chat que se conectó o desconectó. */
async function announcePresence(userId, online) {
    const server = io();
    if (!server) return;
    const contacts = await chat.contactsOf(userId);
    for (const c of contacts) server.to(`user:${c}`).emit(online ? 'user_online' : 'user_offline', { userId });
}

/**
 * Registra los eventos de chat de un socket ya autenticado.
 * @param {import('socket.io').Socket} socket
 */
function register(socket) {
    const userId = socket.userId;
    const safe = (event, handler) => socket.on(event, async (payload = {}, ack) => {
        try {
            const conversationId = payload && payload.conversationId;
            if (!UUID.test(String(conversationId || ''))) throw new Error('conversationId inválido');
            const out = await handler(conversationId, payload);
            if (typeof ack === 'function') ack({ ok: true, ...(out ? { data: out } : {}) });
        } catch (error) {
            logger.debug(`[Chat] ${event} rechazado: ${error.message}`);
            if (typeof ack === 'function') ack({ ok: false, error: 'No se pudo completar.' });
            else socket.emit('chat_error', { event });
        }
    });

    safe('join_conversation', async (conversationId) => {
        await chat.assertParticipant(conversationId, userId);
        socket.join(`conv:${conversationId}`);
    });

    safe('leave_conversation', async (conversationId) => {
        socket.leave(`conv:${conversationId}`);
    });

    safe('send_message', async (conversationId, { content }) => {
        const { message, partners } = await chat.sendMessage(userId, conversationId, content);
        socket.emit('message_sent', message);
        await deliver(message, partners);
        return message;
    });

    const typing = (isTyping) => async (conversationId) => {
        await chat.assertParticipant(conversationId, userId);
        socket.to(`conv:${conversationId}`).emit('user_typing', { conversationId, userId, isTyping });
    };
    safe('typing_start', typing(true));
    safe('typing_stop', typing(false));

    safe('mark_read', async (conversationId) => {
        const partners = await chat.markRead(userId, conversationId);
        emitRead(conversationId, userId, partners);
    });
}

module.exports = { register, deliver, emitRead, emitDeleted, announcePresence };
