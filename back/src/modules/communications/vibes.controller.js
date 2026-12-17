const vibesService = require('./vibes.service');
const { ForbiddenError } = require('../../utils/errors');

class VibesController {
    /**
     * Obtiene el dashboard de vibras del usuario.
     * 
     * Retorna estadísticas de sentimiento y tono emocional
     * basadas en la actividad reciente del usuario.
     * 
     * @param {Object} req - Express request
     * @param {Object} res - Express response
     * @param {Function} next - Express next middleware
     */
    async getDashboard(req, res, next) {
        try {
            const userId = req.user.id;
            const stats = await vibesService.getUserVibes(userId);

            res.status(200).json({
                success: true,
                data: stats
            });
        } catch (error) {
            next(error);
        }
    }

    /**
     * Obtiene las vibras globales de la comunidad.
     * 
     * Agrega estadísticas de todos los posts recientes para
     * mostrar el "pulso" emocional de la plataforma.
     * 
     * @param {Object} req - Express request
     * @param {Object} res - Express response
     * @param {Function} next - Express next middleware
     */
    async getCommunityVibes(req, res, next) {
        try {
            const stats = await vibesService.getCommunityVibes();

            res.status(200).json({
                success: true,
                data: stats
            });
        } catch (error) {
            next(error);
        }
    }
}

/** GET /vibes/user/:userId — solo las propias vibras (`me` o el propio id). */
VibesController.prototype.getUserVibes = async function getUserVibes(req, res, next) {
    try {
        const { userId } = req.params;
        if (userId !== 'me' && userId !== req.user.id) {
            throw new ForbiddenError('Solo puedes ver tus propias vibras.');
        }
        res.json({ success: true, data: await vibesService.getVibesForApp(req.user.id) });
    } catch (error) {
        next(error);
    }
};

/** GET /vibes/community-pulse — promedio de emociones de la última semana. */
VibesController.prototype.getCommunityPulse = async function getCommunityPulse(req, res, next) {
    try {
        res.json({ success: true, data: await vibesService.getCommunityPulse() });
    } catch (error) {
        next(error);
    }
};

module.exports = new VibesController();

