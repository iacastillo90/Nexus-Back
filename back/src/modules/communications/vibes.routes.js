/**
 * @fileoverview Routes for Vibes (Sentiment Analysis).
 * Handles user dashboard and community vibe trends.
 * @module routes/vibes
 */
const express = require('express');
const vibesController = require('./vibes.controller');
const authMiddleware = require('../../middleware/auth');

const router = express.Router();

router.use(authMiddleware.authenticate);

// GET /api/v1/vibes/dashboard - User's emotional dashboard
router.get('/dashboard',
    vibesController.getDashboard
);

// GET /api/v1/vibes/community - Global community trends
router.get('/community',
    vibesController.getCommunityVibes
);

// GET /api/v1/vibes/user/:userId - Vibras del usuario con la forma de la app
router.get('/user/:userId', vibesController.getUserVibes);

// GET /api/v1/vibes/community-pulse - Emociones promedio de la comunidad
router.get('/community-pulse', vibesController.getCommunityPulse);

module.exports = router;

