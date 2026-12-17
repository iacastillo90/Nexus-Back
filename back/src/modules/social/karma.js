/**
 * Karma en la forma que lee la app. Si el cálculo completo falla (por
 * ejemplo sin Redis), usa los puntos guardados para no romper el perfil.
 */
const { User } = require('../../models');
const karmaService = require('../communications/karma.service');
const logger = require('../../utils/logger');

const ORDER = ['SUSPICIOUS', 'NEWCOMER', 'ESTABLISHED', 'VERIFIED'];

function tierProgress(score, tierKey) {
    const tiers = karmaService.KARMA_TIERS;
    const i = ORDER.indexOf(tierKey);
    const min = tiers[tierKey] ? tiers[tierKey].minScore : 0;
    const next = i >= 0 && i < ORDER.length - 1 ? tiers[ORDER[i + 1]].minScore : 1000;
    if (next <= min) return 1;
    return Math.max(0, Math.min(1, (score - min) / (next - min)));
}

function tierFor(score) {
    const tiers = karmaService.KARMA_TIERS;
    return [...ORDER].reverse().find((k) => score >= tiers[k].minScore) || 'SUSPICIOUS';
}

async function appKarma(userId) {
    try {
        let k = await karmaService.calculateKarmaScore(userId, { detailed: true });
        if (!k.breakdown) k = await karmaService.calculateKarmaScore(userId, { detailed: true, forceRecalculate: true });
        const b = k.breakdown || {};
        return {
            totalScore: k.score,
            authenticityScore: b.trustScore || 0,
            contributionScore: b.engagementScore || 0,
            communityScore: b.pageRankScore || 0,
            consistencyScore: b.accountAgeScore || 0,
            tier: k.name,
            tierProgress: tierProgress(k.score, k.tier),
            privileges: k.privileges || [],
        };
    } catch (error) {
        logger.warn(`[Karma] Usando puntos guardados: ${error.message}`);
        const user = await User.findByPk(userId, { attributes: ['karmaPoints'] });
        const score = Math.max(0, Math.min(1000, (user && user.karmaPoints) || 0));
        const key = tierFor(score);
        const tier = karmaService.KARMA_TIERS[key];
        return {
            totalScore: score,
            authenticityScore: 0,
            contributionScore: 0,
            communityScore: 0,
            consistencyScore: 0,
            tier: tier.name,
            tierProgress: tierProgress(score, key),
            privileges: tier.privileges,
        };
    }
}

module.exports = { appKarma };
