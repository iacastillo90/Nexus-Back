/**
 * @fileoverview Routes for Voice Cloning and TTS.
 * Handles voice profile creation and audio generation.
 * @module routes/voice
 */
const express = require('express');
const voiceController = require('./voice.controller');
const authMiddleware = require('../../middleware/auth');
const { checkQuota } = require('../../middleware/quota.middleware');
const { z } = require('zod');
const validate = require('../../middleware/validator');
const { voiceSampleUpload, handle, cleanupUploads } = require('../../middleware/upload');

const router = express.Router();

router.use(authMiddleware.authenticate);

// GET /api/v1/voice/profile - Estado de la voz clonada
router.get('/profile', voiceController.getProfile);

// POST /api/v1/voice/clone - Upload samples and clone voice
router.post('/clone',
    checkQuota('VOICE_CLONING'),
    cleanupUploads, // ElevenLabs guarda la voz; no conservamos las grabaciones
    handle(voiceSampleUpload, 'array', 'samples', 5),
    voiceController.cloneVoice
);

// POST /api/v1/voice/speak - Generate audio
router.post('/speak',
    validate(z.object({ body: z.object({ text: z.string().trim().min(1).max(1000) }) })),
    checkQuota('TTS_GENERATION'),
    voiceController.speak
);

module.exports = router;

