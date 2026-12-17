/**
 * /api/v1/reports — reportar una publicación o una cuenta.
 * Los bloqueos viven en /users/:userId/block (ver user.routes.js).
 */
const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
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

module.exports = router;
