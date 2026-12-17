const logger = require('../utils/logger');
const { verifyAccessToken } = require('../modules/auth/token.service');

/**
 * Middleware de autenticación JWT.
 * Acepta solo tokens de acceso (no los de recuperación o verificación).
 * Si es válido, adjunta { id, username, role } a req.user.
 */
const authenticate = (req, res, next) => {
    const authHeader = req.headers.authorization;
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
        return res.status(401).json({ error: 'Unauthorized: No token provided' });
    }

    try {
        req.user = verifyAccessToken(authHeader.slice(7));
        next();
    } catch (error) {
        if (error.name === 'TokenExpiredError') {
            return res.status(401).json({ error: 'Unauthorized: Token expired' });
        }
        logger.warn(`[AuthMiddleware] Token rechazado: ${error.message}`);
        return res.status(401).json({ error: 'Unauthorized: Invalid token' });
    }
};

/**
 * Exige uno de los roles indicados. Usar después de `authenticate`.
 * @param {...string} roles
 */
const requireRole = (...roles) => (req, res, next) => {
    if (!req.user || !roles.includes(req.user.role)) {
        return res.status(403).json({ error: 'Forbidden' });
    }
    next();
};

module.exports = { authenticate, requireRole };
