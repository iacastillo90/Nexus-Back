/**
 * @fileoverview Emisión y verificación de tokens.
 *
 * - Token de acceso: JWT corto (JWT_EXPIRES_IN) con `type: 'access'`.
 * - Token de refresco: valor aleatorio opaco; en la base se guarda solo su hash.
 *   Rota en cada uso. Reusar uno ya rotado revoca toda la sesión (familia).
 * - Tokens de un solo propósito (recuperar contraseña, verificar correo): JWT
 *   con audiencia propia, que no sirven como token de acceso.
 * @module modules/auth/token.service
 */
const crypto = require('crypto');
const jwt = require('jsonwebtoken');
const { Op } = require('sequelize');
const { config } = require('../../config');
const { UnauthorizedError } = require('../../utils/errors');

const ISSUER = 'nexus-api';
const AUDIENCE = {
    access: 'nexus-app',
    recovery: 'nexus-password-recovery',
    verification: 'nexus-email-verification',
};
const ALGORITHMS = ['HS256'];

const sha256 = (value) => crypto.createHash('sha256').update(value).digest('hex');

/**
 * Huella corta del hash de contraseña. Cambia cuando cambia la contraseña,
 * así un enlace de recuperación deja de servir apenas se usa.
 */
const passwordFingerprint = (passwordHash) => sha256(passwordHash || '').slice(0, 16);

function signAccessToken(user) {
    const role = typeof user.role === 'string' ? user.role : user.role?.name || 'user';
    return jwt.sign(
        { id: user.id, username: user.username, role, type: 'access' },
        config.jwt.secret,
        { expiresIn: config.jwt.expiresIn, issuer: ISSUER, audience: AUDIENCE.access, algorithm: 'HS256' }
    );
}

/**
 * Verifica un token de acceso. Rechaza tokens de recuperación o verificación.
 * @returns {{id: string, username?: string, role: string}}
 */
function verifyAccessToken(token) {
    const decoded = jwt.verify(token, config.jwt.secret, {
        issuer: ISSUER,
        audience: AUDIENCE.access,
        algorithms: ALGORITHMS,
    });
    if (decoded.type !== 'access') {
        throw new jwt.JsonWebTokenError('invalid token type');
    }
    return { id: decoded.id, username: decoded.username, role: decoded.role || 'user' };
}

function signPurposeToken(purpose, user, expiresIn) {
    const payload = { id: user.id, type: purpose };
    if (purpose === 'recovery') payload.pwf = passwordFingerprint(user.passwordHash);
    if (purpose === 'verification') payload.email = user.email;
    return jwt.sign(payload, config.jwt.secret, {
        expiresIn,
        issuer: ISSUER,
        audience: AUDIENCE[purpose],
        algorithm: 'HS256',
    });
}

function verifyPurposeToken(purpose, token) {
    const decoded = jwt.verify(token, config.jwt.secret, {
        issuer: ISSUER,
        audience: AUDIENCE[purpose],
        algorithms: ALGORITHMS,
    });
    if (decoded.type !== purpose) {
        throw new jwt.JsonWebTokenError('invalid token type');
    }
    return decoded;
}

function models() {
    return require('../../models');
}

/**
 * Crea un token de refresco nuevo. Sin `familyId` abre una sesión nueva.
 * @returns {Promise<string>} El token en claro (solo se entrega al cliente).
 */
async function issueRefreshToken(userId, familyId = crypto.randomUUID()) {
    const { RefreshToken } = models();
    const token = crypto.randomBytes(48).toString('base64url');
    const expiresAt = new Date(Date.now() + config.jwt.refreshTtlDays * 24 * 60 * 60 * 1000);
    await RefreshToken.create({ userId, tokenHash: sha256(token), familyId, expiresAt });
    return token;
}

/** Emite el par de tokens de una sesión nueva. */
async function issueSession(user) {
    return {
        token: signAccessToken(user),
        refreshToken: await issueRefreshToken(user.id),
    };
}

/**
 * Cambia un token de refresco por un par nuevo.
 * @throws {UnauthorizedError} Si el token no existe, venció, fue revocado o el usuario está inactivo.
 */
async function rotateRefreshToken(refreshToken) {
    const { RefreshToken, User, Role } = models();
    if (!refreshToken || typeof refreshToken !== 'string') {
        throw new UnauthorizedError('Sesión inválida.');
    }

    const stored = await RefreshToken.findOne({ where: { tokenHash: sha256(refreshToken) } });
    if (!stored) throw new UnauthorizedError('Sesión inválida.');

    if (stored.revokedAt) {
        // Un token ya usado volvió a aparecer: puede haber sido robado.
        await revokeFamily(stored.familyId);
        throw new UnauthorizedError('Sesión inválida.');
    }
    if (stored.expiresAt < new Date()) {
        throw new UnauthorizedError('La sesión expiró.');
    }

    const user = await User.findByPk(stored.userId, {
        include: [{ model: Role, as: 'role', attributes: ['name'] }],
    });
    if (!user || user.isActive === false) {
        await revokeFamily(stored.familyId);
        throw new UnauthorizedError('Sesión inválida.');
    }

    // Marca el token como usado solo si nadie lo usó en paralelo.
    const [updated] = await RefreshToken.update(
        { revokedAt: new Date() },
        { where: { id: stored.id, revokedAt: null } }
    );
    if (updated === 0) {
        await revokeFamily(stored.familyId);
        throw new UnauthorizedError('Sesión inválida.');
    }

    return {
        token: signAccessToken(user),
        refreshToken: await issueRefreshToken(user.id, stored.familyId),
        user,
    };
}

async function revokeFamily(familyId) {
    const { RefreshToken } = models();
    await RefreshToken.update(
        { revokedAt: new Date() },
        { where: { familyId, revokedAt: null } }
    );
}

/** Cierra la sesión a la que pertenece el token de refresco (si existe). */
async function revokeSession(refreshToken) {
    const { RefreshToken } = models();
    if (!refreshToken) return;
    const stored = await RefreshToken.findOne({ where: { tokenHash: sha256(refreshToken) } });
    if (stored) await revokeFamily(stored.familyId);
}

/** Cierra todas las sesiones del usuario (cambio de contraseña, cuenta borrada). */
async function revokeAllForUser(userId) {
    const { RefreshToken } = models();
    await RefreshToken.update(
        { revokedAt: new Date() },
        { where: { userId, revokedAt: null } }
    );
}

/** Borra tokens vencidos hace más de un día. */
async function purgeExpired() {
    const { RefreshToken } = models();
    return RefreshToken.destroy({
        where: { expiresAt: { [Op.lt]: new Date(Date.now() - 24 * 60 * 60 * 1000) } },
    });
}

module.exports = {
    signAccessToken,
    verifyAccessToken,
    signPurposeToken,
    verifyPurposeToken,
    passwordFingerprint,
    issueSession,
    rotateRefreshToken,
    revokeSession,
    revokeAllForUser,
    purgeExpired,
};
