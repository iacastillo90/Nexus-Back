/**
 * @fileoverview Límites de peticiones por IP.
 *
 * Los contadores viven en Redis, así todas las instancias del backend
 * comparten la misma cuenta. Si Redis no responde, cada instancia sigue
 * contando en su memoria hasta que vuelva, en vez de dejar pasar todo.
 * @module middleware/rateLimit
 */
const { rateLimit, MemoryStore } = require('express-rate-limit');
const { config, env } = require('../config');
const { getRedisClient } = require('../config/redis');
const logger = require('../utils/logger');

const WINDOW_MS = 15 * 60 * 1000;
const REDIS_TIMEOUT_MS = 500;
// En tests los límites no aplican, para que las suites no dependan del orden.
const skip = () => env.NODE_ENV === 'test';

const message = (text) => ({ error: 'TooManyRequests', message: text });

function withTimeout(promise, ms) {
    let timer;
    const timeout = new Promise((_, reject) => {
        timer = setTimeout(() => reject(new Error('Redis no respondió a tiempo')), ms);
    });
    return Promise.race([promise, timeout]).finally(() => clearTimeout(timer));
}

/** Almacén de express-rate-limit sobre Redis, con memoria de respaldo. */
class RedisStore {
    /**
     * @param {string} name - Nombre del límite (separa las claves en Redis).
     * @param {{ getClient?: Function, timeoutMs?: number }} [deps]
     */
    constructor(name, { getClient = getRedisClient, timeoutMs = REDIS_TIMEOUT_MS } = {}) {
        this.prefix = `rl:${name}:`;
        this.localKeys = false;
        this.getClient = getClient;
        this.timeoutMs = timeoutMs;
        this.windowMs = WINDOW_MS;
        this.fallback = new MemoryStore();
        this.warned = false;
    }

    init(options) {
        this.windowMs = options.windowMs;
        this.fallback.init(options);
    }

    async redis(fn) {
        const client = await withTimeout(this.getClient(), this.timeoutMs);
        const result = await withTimeout(fn(client), this.timeoutMs);
        this.warned = false;
        return result;
    }

    onError(error) {
        if (!this.warned) {
            logger.warn(`[RateLimit] Redis no disponible, se cuenta en memoria: ${error.message}`);
            this.warned = true;
        }
    }

    async increment(key) {
        const k = this.prefix + key;
        try {
            const [hits, , ttl] = await this.redis((c) => c.multi()
                .incr(k)
                .pExpire(k, this.windowMs, 'NX')
                .pTTL(k)
                .exec());
            const ms = Number(ttl) > 0 ? Number(ttl) : this.windowMs;
            return { totalHits: Number(hits), resetTime: new Date(Date.now() + ms) };
        } catch (error) {
            this.onError(error);
            return this.fallback.increment(key);
        }
    }

    async decrement(key) {
        try {
            await this.redis((c) => c.decr(this.prefix + key));
        } catch (error) {
            this.onError(error);
            await this.fallback.decrement(key);
        }
    }

    async resetKey(key) {
        try {
            await this.redis((c) => c.del(this.prefix + key));
        } catch (error) {
            this.onError(error);
        }
        await this.fallback.resetKey(key);
    }
}

/** Límite general para toda la API. */
const apiLimiter = rateLimit({
    windowMs: WINDOW_MS,
    limit: config.rateLimit.max,
    standardHeaders: 'draft-8',
    legacyHeaders: false,
    skip,
    store: new RedisStore('api'),
    message: message('Demasiadas solicitudes. Intenta de nuevo en unos minutos.'),
});

/** Límite estricto para login, registro, recuperación y refresco. */
const authLimiter = rateLimit({
    windowMs: WINDOW_MS,
    limit: config.rateLimit.authMax,
    standardHeaders: 'draft-8',
    legacyHeaders: false,
    skip,
    store: new RedisStore('auth'),
    message: message('Demasiados intentos. Espera unos minutos antes de volver a intentarlo.'),
});

module.exports = { apiLimiter, authLimiter, RedisStore };
