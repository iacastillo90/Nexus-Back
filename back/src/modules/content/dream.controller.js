/**
 * Sueños colectivos. Respuestas { success, data }.
 */
const dreamService = require('./dream.service');
const { readPage } = require('../../utils/pagination');

const handle = (fn) => async (req, res, next) => {
    try {
        const { status = 200, data } = await fn(req);
        res.status(status).json({ success: true, data });
    } catch (err) {
        next(err);
    }
};

module.exports = {
    listDreams: handle(async (req) => ({
        data: await dreamService.listDreams(req.user.id, { status: req.query.status, ...readPage(req.query) }),
    })),
    createDream: handle(async (req) => ({ status: 201, data: await dreamService.createDream(req.user.id, req.body) })),
    getDream: handle(async (req) => ({ data: await dreamService.getDream(req.params.id, req.user.id) })),
    listContributions: handle(async (req) => ({
        data: await dreamService.listContributions(req.params.id, req.user.id, readPage(req.query, 50)),
    })),
    addContribution: handle(async (req) => ({
        status: 201, data: await dreamService.addContribution(req.params.id, req.user.id, req.body.content),
    })),
    likeDream: handle(async (req) => ({ data: await dreamService.toggleDreamLike(req.params.id, req.user.id) })),
    likeContribution: handle(async (req) => ({
        data: await dreamService.toggleContributionLike(req.params.contributionId, req.user.id),
    })),
    archiveDream: handle(async (req) => ({ data: await dreamService.archiveDream(req.params.id, req.user) })),
};
