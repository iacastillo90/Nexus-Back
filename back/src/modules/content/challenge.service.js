const { Challenge, ChallengeParticipant, User, sequelize } = require('../../models');
const { NotFoundError, ValidationError } = require('../../utils/errors');
const logger = require('../../utils/logger');
const { Op } = require('sequelize');

/**
 * Forma que usa la app: el desafío y, si la persona participa, su avance.
 * @param {object} challenge
 * @param {object|null} participation
 * @param {number} participantCount
 */
function present(challenge, participation, participantCount = 0) {
    const c = typeof challenge.toJSON === 'function' ? challenge.toJSON() : challenge;
    const p = participation && typeof participation.toJSON === 'function' ? participation.toJSON() : participation;
    const req = c.requirements || {};
    return {
        id: c.id,
        title: c.title,
        description: c.description || null,
        type: c.type,
        requirement: { type: req.type || null, value: req.value ?? null, count: Number(req.count) || 1 },
        reward: { points: (c.reward && Number(c.reward.points)) || 0, badge: (c.reward && c.reward.badge) || null },
        startDate: c.startDate,
        endDate: c.endDate,
        participantCount,
        joined: Boolean(p),
        progress: p ? p.progress : 0,
        status: p ? p.status : null,
        completedAt: p ? p.completedAt || null : null,
    };
}

async function countParticipants(ids) {
    if (ids.length === 0) return new Map();
    const rows = await ChallengeParticipant.findAll({
        attributes: ['challengeId', [sequelize.fn('COUNT', sequelize.col('id')), 'n']],
        where: { challengeId: ids },
        group: ['challengeId'],
        raw: true,
    });
    return new Map(rows.map((r) => [r.challengeId, Number(r.n)]));
}

function isOpen(challenge, now = new Date()) {
    return challenge.isActive && challenge.startDate <= now && challenge.endDate >= now;
}

class ChallengeService {
    /** Crea un desafío (solo administración; el cuerpo ya viene validado). */
    async createChallenge(data) {
        return Challenge.create(data);
    }

    /** Desafíos abiertos ahora, con el avance de quien consulta. */
    async getActiveChallenges(userId) {
        const now = new Date();
        const challenges = await Challenge.findAll({
            where: { isActive: true, startDate: { [Op.lte]: now }, endDate: { [Op.gte]: now } },
            order: [['endDate', 'ASC']],
        });
        const ids = challenges.map((c) => c.id);
        const [counts, mine] = await Promise.all([
            countParticipants(ids),
            userId && ids.length
                ? ChallengeParticipant.findAll({ where: { userId, challengeId: ids } })
                : [],
        ]);
        const byChallenge = new Map(mine.map((p) => [p.challengeId, p]));
        return challenges.map((c) => present(c, byChallenge.get(c.id) || null, counts.get(c.id) || 0));
    }

    /** Une a la persona a un desafío abierto. */
    async joinChallenge(userId, challengeId) {
        const challenge = await Challenge.findByPk(challengeId);
        if (!challenge) throw new NotFoundError('Desafío no encontrado.');
        if (!isOpen(challenge)) throw new ValidationError('Este desafío no está abierto.');

        const [participation, created] = await ChallengeParticipant.findOrCreate({
            where: { userId, challengeId },
            defaults: { status: 'active', progress: 0 },
        });
        if (!created) throw new ValidationError('Ya participas en este desafío.');

        const counts = await countParticipants([challengeId]);
        return present(challenge, participation, counts.get(challengeId) || 1);
    }

    /**
     * Suma avance a los desafíos activos de la persona que piden esta acción.
     * Al completar uno se suman sus puntos de karma.
     * @param {string} userId
     * @param {string} actionType - p. ej. 'post_sentiment'
     * @param {object} actionData - p. ej. { sentiment: 'positive' }
     */
    async updateProgress(userId, actionType, actionData = {}) {
        try {
            const now = new Date();
            const participations = await ChallengeParticipant.findAll({
                where: { userId, status: 'active' },
                include: [{
                    model: Challenge,
                    as: 'challenge',
                    where: { isActive: true, endDate: { [Op.gte]: now } },
                }],
            });

            for (const p of participations) {
                const req = p.challenge.requirements || {};
                if (req.type !== actionType) continue;
                if (req.value !== undefined && req.value !== null && req.value !== actionData.sentiment) continue;

                const goal = Number(req.count) || 1;
                p.progress += 1;
                if (p.progress >= goal) {
                    p.status = 'completed';
                    p.completedAt = now;
                }
                await p.save();

                const points = p.challenge.reward && Number(p.challenge.reward.points);
                if (p.status === 'completed' && points > 0) {
                    await User.increment({ karmaPoints: points }, { where: { id: userId } });
                    logger.info(`[ChallengeService] User ${userId} completed challenge ${p.challengeId} (+${points} karma)`);
                }
            }
        } catch (error) {
            logger.error(`[ChallengeService] Error updating progress: ${error.message}`);
        }
    }

    /** Desafíos en los que participa la persona, del más reciente al más antiguo. */
    async getUserChallenges(userId) {
        const rows = await ChallengeParticipant.findAll({
            where: { userId },
            include: [{ model: Challenge, as: 'challenge' }],
            order: [['createdAt', 'DESC']],
        });
        const counts = await countParticipants(rows.map((r) => r.challengeId));
        return rows.map((r) => present(r.challenge, r, counts.get(r.challengeId) || 0));
    }
}

module.exports = new ChallengeService();
