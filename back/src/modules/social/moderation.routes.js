/**
 * /api/v1/reports — reportar una publicación o una cuenta, y el panel de
 * moderación para los admins (listar, decidir, reactivar cuentas).
 * Los bloqueos viven en /users/:userId/block (ver user.routes.js).
 */
const express = require('express');
const { z } = require('zod');
const { authenticate, requireRole } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const moderation = require('./moderation.service');

const router = express.Router();
router.use(authenticate);

const reportSchema = z.object({
    body: z
        .object({
            postId: z.string().uuid().optional(),
            userId: z.string().uuid().optional(),
            reason: z.enum(moderation.REASONS),
            details: z.string().trim().max(500).optional(),
        })
        .refine((b) => Boolean(b.postId) !== Boolean(b.userId), 'Indica una publicación o una cuenta, no ambas.'),
});

router.post('/', validate(reportSchema), async (req, res, next) => {
    try {
        const result = await moderation.report(req.user.id, req.body);
        res.status(result.created ? 201 : 200).json({
            success: true,
            data: result,
            message: 'Gracias. Revisaremos el reporte.',
        });
    } catch (error) {
        next(error);
    }
});

const listSchema = z.object({
    query: z.object({
        status: z.enum(moderation.STATUSES).optional(),
        limit: z.coerce.number().int().min(1).max(100).optional(),
        offset: z.coerce.number().int().min(0).optional(),
    }),
});

const resolveSchema = z.object({
    params: z.object({ reportId: z.string().uuid() }),
    body: z.object({ action: z.enum(moderation.ACTIONS) }),
});

const userParamSchema = z.object({ params: z.object({ userId: z.string().uuid() }) });

// Moderadores y admins revisan reportes.
const admin = requireRole('admin', 'moderator');

router.get('/', admin, validate(listSchema), async (req, res, next) => {
    try {
        const limit = Number(req.query.limit ?? 20);
        const offset = Number(req.query.offset ?? 0);
        const data = await moderation.listReports({ status: req.query.status || 'pending', limit, offset });
        res.json({ success: true, data, meta: { limit, offset } });
    } catch (error) {
        next(error);
    }
});

router.patch('/:reportId', admin, validate(resolveSchema), async (req, res, next) => {
    try {
        const data = await moderation.resolveReport(req.user.id, req.params.reportId, req.body.action);
        res.json({ success: true, data });
    } catch (error) {
        next(error);
    }
});

router.post('/users/:userId/reactivate', admin, validate(userParamSchema), async (req, res, next) => {
    try {
        const data = await moderation.reactivateUser(req.user.id, req.params.userId);
        res.json({ success: true, data });
    } catch (error) {
        next(error);
    }
});

module.exports = router;
