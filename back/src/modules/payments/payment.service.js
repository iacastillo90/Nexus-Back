/**
 * @fileoverview Suscripciones vía RevenueCat (App Store y Google Play).
 *
 * Las compras dentro de la app pasan por las tiendas; RevenueCat avisa por
 * webhook y aquí se actualiza el acceso del usuario. La app debe llamar a
 * `Purchases.logIn(<id del usuario en Nexus>)` para que el evento llegue con
 * ese id en `app_user_id`.
 * @module modules/payments/payment.service
 */
const logger = require('../../utils/logger');
const { User } = require('../../models');

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

// Eventos que dan o mantienen acceso hasta `expiration_at_ms`.
const GRANT_EVENTS = new Set([
    'INITIAL_PURCHASE',
    'RENEWAL',
    'UNCANCELLATION',
    'PRODUCT_CHANGE',
    'NON_RENEWING_PURCHASE',
    'SUBSCRIPTION_EXTENDED',
    'TEMPORARY_ENTITLEMENT_GRANT',
]);
// CANCELLATION y BILLING_ISSUE no quitan el acceso: sigue hasta que vence.
const KEEP_EVENTS = new Set(['CANCELLATION', 'BILLING_ISSUE', 'SUBSCRIPTION_PAUSED']);

/** Plan de Echo según los entitlements activos del evento. */
function planFromEntitlements(entitlementIds = []) {
    const ids = entitlementIds.map((id) => String(id).toLowerCase());
    if (ids.includes('creator')) return 'creator';
    return 'premium';
}

class PaymentService {
    /**
     * Aplica un evento del webhook de RevenueCat.
     * Ignora eventos de usuarios anónimos, de usuarios inexistentes y eventos
     * más viejos que el último aplicado.
     * @param {Object} body - Cuerpo del webhook ({ event }).
     * @returns {Promise<{applied: boolean, reason?: string}>}
     */
    async handleRevenueCatWebhook(body) {
        const event = body && body.event;
        if (!event || !event.type) {
            return { applied: false, reason: 'invalid_event' };
        }

        if (event.type === 'TRANSFER') {
            const results = [];
            for (const id of event.transferred_from || []) {
                results.push(await this._applyAccess(id, { active: false, eventAt: event.event_timestamp_ms }));
            }
            for (const id of event.transferred_to || []) {
                results.push(
                    await this._applyAccess(id, {
                        active: true,
                        expiresAt: event.expiration_at_ms,
                        plan: planFromEntitlements(event.entitlement_ids),
                        eventAt: event.event_timestamp_ms,
                    })
                );
            }
            return { applied: results.some((r) => r.applied) };
        }

        const userId = event.app_user_id;
        if (GRANT_EVENTS.has(event.type)) {
            const stillValid = !event.expiration_at_ms || event.expiration_at_ms > Date.now();
            return this._applyAccess(userId, {
                active: stillValid,
                expiresAt: event.expiration_at_ms,
                plan: planFromEntitlements(event.entitlement_ids),
                eventAt: event.event_timestamp_ms,
            });
        }
        if (event.type === 'EXPIRATION') {
            return this._applyAccess(userId, { active: false, eventAt: event.event_timestamp_ms });
        }
        if (KEEP_EVENTS.has(event.type)) {
            logger.info(`[RevenueCat] ${event.type} para ${userId}: el acceso sigue hasta el vencimiento.`);
            return { applied: false, reason: 'no_change' };
        }

        logger.info(`[RevenueCat] Evento ${event.type} sin acción.`);
        return { applied: false, reason: 'ignored_type' };
    }

    async _applyAccess(userId, { active, expiresAt, plan, eventAt }) {
        if (!userId || !UUID_RE.test(userId)) {
            // Ids anónimos ($RCAnonymousID:...) no corresponden a un usuario de Nexus.
            logger.warn('[RevenueCat] Evento con app_user_id que no es de Nexus.');
            return { applied: false, reason: 'unknown_user' };
        }

        const user = await User.findByPk(userId);
        if (!user) {
            logger.warn(`[RevenueCat] Usuario ${userId} no encontrado.`);
            return { applied: false, reason: 'unknown_user' };
        }

        const eventDate = eventAt ? new Date(Number(eventAt)) : new Date();
        if (user.premiumEventAt && eventDate <= user.premiumEventAt) {
            return { applied: false, reason: 'stale_event' };
        }

        user.isPremium = active;
        user.premiumExpiresAt = active && expiresAt ? new Date(Number(expiresAt)) : active ? null : user.premiumExpiresAt;
        user.echoPlan = active ? plan || 'premium' : 'free';
        user.premiumEventAt = eventDate;
        await user.save();

        logger.info(`[RevenueCat] Usuario ${userId}: premium=${active}, plan=${user.echoPlan}.`);
        return { applied: true };
    }
}

module.exports = new PaymentService();
