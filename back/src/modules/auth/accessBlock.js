/**
 * @fileoverview Cuentas cuyo token de acceso ya no vale aunque no haya vencido.
 *
 * Los tokens de acceso duran pocos minutos y no se consultan en la base en
 * cada petición. Cuando una cuenta se suspende o se borra, se anota aquí (en
 * Redis) para cortarla al instante, y se cierran sus sockets abiertos.
 * Si Redis no responde, no se bloquea a nadie: el token vence solo.
 * @module modules/auth/accessBlock
 */
const { getRedisClient } = require('../../config/redis');
const logger = require('../../utils/logger');

const PREFIX = 'auth:blocked:';
// Más que la vida de cualquier token de acceso.
const TTL_SECONDS = 24 * 60 * 60;
const TIMEOUT_MS = 300;

function withTimeout(promise) {
    let timer;
    const timeout = new Promise((_, reject) => {
        timer = setTimeout(() => reject(new Error('Redis no respondió a tiempo')), TIMEOUT_MS);
    });
    return Promise.race([promise, timeout]).finally(() => clearTimeout(timer));
}

function disconnectSockets(userId) {
    try {
        const { getIO } = require('../../config/socket');
        getIO().in(`user:${userId}`).disconnectSockets(true);
    } catch {
        // Sin Socket.IO (tests o proceso sin sockets) no hay nada que cerrar.
    }
}

/** Corta los tokens de acceso vigentes de la cuenta. */
async function block(userId) {
    disconnectSockets(userId);
    try {
        const client = await withTimeout(getRedisClient());
        await withTimeout(client.set(PREFIX + userId, '1', { EX: TTL_SECONDS }));
    } catch (error) {
        logger.warn(`[AccessBlock] No se pudo bloquear ${userId}: ${error.message}`);
    }
}

/** Deja de bloquear la cuenta (por ejemplo, al reactivarla). */
async function unblock(userId) {
    try {
        const client = await withTimeout(getRedisClient());
        await withTimeout(client.del(PREFIX + userId));
    } catch (error) {
        logger.warn(`[AccessBlock] No se pudo desbloquear ${userId}: ${error.message}`);
    }
}

/** ¿El token de esta cuenta está cortado? */
async function isBlocked(userId) {
    try {
        const client = await withTimeout(getRedisClient());
        return (await withTimeout(client.exists(PREFIX + userId))) === 1;
    } catch (error) {
        logger.warn(`[AccessBlock] Redis no disponible: ${error.message}`);
        return false;
    }
}

module.exports = { block, unblock, isBlocked };
