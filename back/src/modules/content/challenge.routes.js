/**
 * @fileoverview Routes for Challenge management.
 * Handles listing, creating, and joining challenges.
 * @module routes/challenges
 */
const express = require('express');
const challengeController = require('./challenge.controller');
const { z } = require('zod');
const authMiddleware = require('../../middleware/auth');
const validate = require('../../middleware/validator');

const router = express.Router();

router.use(authMiddleware.authenticate);

// GET /api/v1/challenges - List active challenges
router.get('/', challengeController.listChallenges);

// GET /api/v1/challenges/my - List user's challenges
router.get('/my', challengeController.getUserChallenges);

const createChallengeSchema = z.object({
    body: z.object({
        title: z.string().trim().min(3).max(120),
        description: z.string().trim().max(1000).optional(),
        type: z.enum(['daily', 'weekly', 'special']),
        requirements: z.object({
            type: z.string().trim().min(1).max(40),
            value: z.union([z.string().max(60), z.number()]).optional(),
            count: z.number().int().min(1).max(1000).optional(),
        }),
        reward: z.object({ points: z.number().int().min(0).max(10000).optional(), badge: z.string().max(60).optional() }),
        startDate: z.coerce.date(),
        endDate: z.coerce.date(),
        isActive: z.boolean().optional(),
    }).refine((b) => b.endDate > b.startDate, { message: 'La fecha de término debe ser posterior al inicio.', path: ['endDate'] }),
});

// POST /api/v1/challenges - Crear desafío (solo administración)
router.post('/',
    authMiddleware.requireRole('admin'),
    validate(createChallengeSchema),
    challengeController.createChallenge
);

// POST /api/v1/challenges/:challengeId/join - Join a challenge
router.post('/:challengeId/join',
    validate(z.object({ params: z.object({ challengeId: z.string().uuid('Identificador no válido.') }) })),
    challengeController.joinChallenge);

module.exports = router;

