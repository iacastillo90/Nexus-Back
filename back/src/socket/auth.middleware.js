const logger = require('../utils/logger');
const { verifyAccessToken } = require('../modules/auth/token.service');

/**
 * Middleware de autenticación para Socket.IO.
 * Verifica el token de acceso del handshake.
 */
function authenticateSocket(socket, next) {
    try {
        const token = socket.handshake.auth?.token || socket.handshake.headers.authorization?.split(' ')[1];
        if (!token) {
            return next(new Error('Authentication error: No token provided'));
        }

        const user = verifyAccessToken(token);
        socket.userId = user.id;
        socket.username = user.username;
        socket.userRole = user.role;
        next();
    } catch (error) {
        logger.warn(`[Socket.IO] Authentication failed: ${error.message}`);
        next(new Error('Authentication error: Invalid token'));
    }
}

module.exports = authenticateSocket;
