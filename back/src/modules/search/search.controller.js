/**
 * Búsqueda: GET /search y GET /search/trending-tags. Respuestas { success, data }.
 */
const discovery = require('./discovery.service');
const { readPage } = require('../../utils/pagination');

async function search(req, res, next) {
    try {
        const { q, type } = req.query;
        const { limit, offset } = readPage(req.query);
        const data = await discovery.search(req.user.id, { q, type: type || 'all', limit, offset });
        res.json({ success: true, data, meta: { query: q, type: type || 'all', limit, offset } });
    } catch (err) {
        next(err);
    }
}

async function trendingTags(req, res, next) {
    try {
        const limit = Math.min(parseInt(req.query.limit, 10) || 10, 30);
        res.json({ success: true, data: await discovery.trendingTags(limit) });
    } catch (err) {
        next(err);
    }
}

module.exports = { search, trendingTags };
