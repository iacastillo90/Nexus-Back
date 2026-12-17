/**
 * @fileoverview Rutas de pagos. Las suscripciones se compran en las tiendas
 * mediante RevenueCat; este backend solo recibe su webhook.
 * @module modules/payments/payment.routes
 */
const crypto = require('crypto');
const express = require('express');
const paymentService = require('./payment.service');
const { authenticate } = require('../../middleware/auth');
const logger = require('../../utils/logger');

const router = express.Router();

function isAuthorizedWebhook(req) {
    const { config } = require('../../config');
    const expected = config.payments.revenuecatAuth;
    if (!expected) return null;
    const received = Buffer.from(req.headers.authorization || '');
    const wanted = Buffer.from(`Bearer ${expected}`);
    return received.length === wanted.length && crypto.timingSafeEqual(received, wanted);
}

/**
 * POST /api/v1/payments/revenuecat/webhook
 * Lo llama RevenueCat con "Authorization: Bearer <REVENUECAT_WEBHOOK_AUTH>".
 */
router.post('/revenuecat/webhook', async (req, res, next) => {
    try {
        const authorized = isAuthorizedWebhook(req);
        if (authorized === null) {
            logger.warn('[RevenueCat] Webhook recibido sin REVENUECAT_WEBHOOK_AUTH configurado.');
            return res.status(503).json({ error: 'Webhook not configured' });
        }
        if (!authorized) {
            logger.warn('[RevenueCat] Webhook con autorización inválida.');
            return res.status(401).json({ error: 'Unauthorized' });
        }

        const result = await paymentService.handleRevenueCatWebhook(req.body);
        // 200 también para eventos ignorados, así RevenueCat no los reintenta.
        res.status(200).json({ received: true, applied: result.applied });
    } catch (error) {
        next(error);
    }
});

/**
 * GET /api/v1/payments/status
 * Estado de la suscripción del usuario con sesión.
 */
router.get('/status', authenticate, async (req, res, next) => {
    try {
        const { User } = require('../../models');
        const user = await User.findByPk(req.user.id);
        if (!user) return res.status(404).json({ error: 'Usuario no encontrado.' });
        res.status(200).json({
            isPremium: user.isPremium,
            plan: user.echoPlan,
            expiresAt: user.premiumExpiresAt,
        });
    } catch (error) {
        next(error);
    }
});

module.exports = router;
