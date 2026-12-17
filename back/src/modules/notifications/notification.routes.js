const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { NotFoundError } = require('../../utils/errors');
const service = require('./notification.service');
const { pageQuery, readPage } = require('../../utils/pagination');

const router = express.Router();
router.use(authenticate);

const idParam = validate(z.object({ params: z.object({ id: z.string().uuid() }) }));

const wrap = (fn) => async (req, res, next) => {
    try {
        await fn(req, res);
    } catch (err) {
        next(err);
    }
};

// Siempre del usuario con sesión: se ignora cualquier userId que mande la app.
router.get('/', validate(pageQuery), wrap(async (req, res) => {
    const page = readPage(req.query);
    const data = await service.list(req.user.id, page);
    res.json({ success: true, data, meta: { ...page, count: data.length } });
}));

router.get('/unread-count', wrap(async (req, res) => {
    const count = await service.unreadCount(req.user.id);
    res.json({ success: true, data: { count }, count });
}));

router.put('/read-all', wrap(async (req, res) => {
    const updated = await service.markAllAsRead(req.user.id);
    res.json({ success: true, data: { updated } });
}));

const markRead = wrap(async (req, res) => {
    if (!(await service.markAsRead(req.params.id, req.user.id))) throw new NotFoundError('Notificación no encontrada.');
    res.json({ success: true });
});
router.put('/:id/read', idParam, markRead);
router.patch('/:id/read', idParam, markRead);

router.delete('/:id', idParam, wrap(async (req, res) => {
    if (!(await service.remove(req.params.id, req.user.id))) throw new NotFoundError('Notificación no encontrada.');
    res.status(204).end();
}));

module.exports = router;
