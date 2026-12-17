/**
 * @fileoverview Límites de peticiones por IP.
 * Usa memoria del proceso: con varias instancias, cada una cuenta por separado.
 * @module middleware/rateLimit
 */
const { rateLimit } = require('express-rate-limit');
const { config, env } = require('../config');

const WINDOW_MS = 15 * 60 * 1000;
// En tests los límites no aplican, para que las suites no dependan del orden.
const skip = () => env.NODE_ENV === 'test';

const message = (text) => ({ error: 'TooManyRequests', message: text });

/** Límite general para toda la API. */
const apiLimiter = rateLimit({
    windowMs: WINDOW_MS,
    limit: config.rateLimit.max,
    standardHeaders: 'draft-8',
    legacyHeaders: false,
    skip,
    message: message('Demasiadas solicitudes. Intenta de nuevo en unos minutos.'),
});

/** Límite estricto para login, registro, recuperación y refresco. */
const authLimiter = rateLimit({
    windowMs: WINDOW_MS,
    limit: config.rateLimit.authMax,
    standardHeaders: 'draft-8',
    legacyHeaders: false,
    skip,
    message: message('Demasiados intentos. Espera unos minutos antes de volver a intentarlo.'),
});

module.exports = { apiLimiter, authLimiter };
