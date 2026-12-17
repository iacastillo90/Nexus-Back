const QuotaService = require('../services/quota.service');
const { User } = require('../models');

/**
 * Plan vigente del usuario, leído de la base en cada pedido para que un
 * vencimiento o una baja (webhook de RevenueCat) se aplique al instante.
 * @param {string} userId
 * @returns {Promise<'free'|'premium'|'creator'>}
 */
async function currentPlan(userId) {
    const user = await User.findByPk(userId, {
        attributes: ['echoPlan', 'isPremium', 'premiumExpiresAt', 'isActive'],
    });
    if (!user || !user.isActive || !user.isPremium) return 'free';
    if (user.premiumExpiresAt && new Date(user.premiumExpiresAt) < new Date()) return 'free';
    return user.echoPlan === 'creator' ? 'creator' : 'premium';
}

/**
 * Comprueba y descuenta la cuota diaria de una acción.
 * @param {string} action - Clave de LIMITS (por ejemplo 'ECHO_PREDICTIONS').
 */
const checkQuota = (action) => async (req, res, next) => {
    try {
        const plan = await currentPlan(req.user.id);
        req.user.plan = plan;
        await QuotaService.checkQuota(req.user.id, plan, action);
        next();
    } catch (error) {
        next(error);
    }
};

module.exports = { checkQuota, currentPlan };
