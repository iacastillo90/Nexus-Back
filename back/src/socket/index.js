const authenticateSocket = require('./auth.middleware');
const logger = require('../utils/logger');
const presenceService = require('../modules/communications/presence.service');
const chatRealtime = require('../modules/chat/chat.realtime');

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

/**
 * Configura los event handlers de Socket.IO.
 * @param {import('socket.io').Server} io - Instancia de Socket.IO
 */
function setupSocketHandlers(io) {
    // Middleware de autenticación
    io.use(authenticateSocket);

    // Los handlers se registran antes de cualquier await: un evento que el
    // cliente envía apenas conecta (por ejemplo join:feed) no se pierde.
    io.on('connection', (socket) => {
        logger.info(`[Socket.IO] User ${socket.username} connected (${socket.id})`);

        // Unir al usuario a su sala personal (para notificaciones y mensajes)
        socket.join(`user:${socket.userId}`);

        // Chat en vivo
        chatRealtime.register(socket);

        // Marcar usuario como online, sin frenar el registro de handlers.
        const online = presenceService.setUserOnline(socket.userId, socket.id)
            .then((cameOnline) => {
                if (cameOnline) chatRealtime.announcePresence(socket.userId, true).catch(() => {});
            })
            .catch((error) => logger.warn(`[Socket.IO] Presencia no disponible: ${error.message}`));

        // --- Event Handlers ---

        // Suscribirse al feed
        socket.on('join:feed', () => {
            socket.join('feed');
            logger.debug(`[Socket.IO] User ${socket.username} joined feed`);
        });

        // Desuscribirse del feed
        socket.on('leave:feed', () => {
            socket.leave('feed');
            logger.debug(`[Socket.IO] User ${socket.username} left feed`);
        });

        // Sala de un sueño colectivo: recibe 'dream:updated' cuando la IA
        // integra nuevos aportes a la narración. Los sueños son públicos.
        socket.on('join:dream', (dreamId) => {
            if (typeof dreamId === 'string' && UUID.test(dreamId)) socket.join(`dream:${dreamId}`);
        });
        socket.on('leave:dream', (dreamId) => {
            if (typeof dreamId === 'string' && UUID.test(dreamId)) socket.leave(`dream:${dreamId}`);
        });

        // Marcar notificación como leída
        socket.on('mark:notification:read', async (notificationId) => {
            try {
                const notificationService = require('../modules/notifications/notification.service');
                await notificationService.markAsRead(notificationId, socket.userId);
                socket.emit('notification:marked', { notificationId });
            } catch (error) {
                logger.error(`[Socket.IO] Error marking notification: ${error.message}`);
                socket.emit('error', { message: 'Failed to mark notification' });
            }
        });

        // Desconexión
        socket.on('disconnect', async () => {
            logger.info(`[Socket.IO] User ${socket.username} disconnected (${socket.id})`);
            // Primero termina de marcarlo online, para no dejarlo online tras irse.
            await online;
            try {
                const wentOffline = await presenceService.setUserOffline(socket.userId, socket.id);
                if (wentOffline) chatRealtime.announcePresence(socket.userId, false).catch(() => {});
            } catch (error) {
                logger.warn(`[Socket.IO] Presencia no disponible: ${error.message}`);
            }
        });
    });

    logger.info('[Socket.IO] Event handlers configured');
}

module.exports = setupSocketHandlers;

