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

const { ValidationError } = require('../../utils/errors');
const router = express.Router();

router.use(authMiddleware.authenticate);

// GET /api/v1/voice/profile - Estado de la voz clonada
router.get('/profile', voiceController.getProfile);

// La voz es un dato biométrico (sensible): sin autorización expresa no se clona.
const requireVoiceConsent = (req, res, next) => {
    if (req.body && String(req.body.consent) === 'true') return next();
    return next(new ValidationError('Para clonar tu voz tienes que autorizar el uso de tus grabaciones.'));
};

// POST /api/v1/voice/clone - Upload samples and clone voice
router.post('/clone',
    checkQuota('VOICE_CLONING'), // primero el plan: sin Premium no hace falta subir nada
    cleanupUploads, // ElevenLabs guarda la voz; no conservamos las grabaciones
    handle(voiceSampleUpload, 'array', 'samples', 5),
    requireVoiceConsent,
    voiceController.cloneVoice
);

// DELETE /api/v1/voice/profile - Borra la voz clonada (retira el consentimiento)
router.delete('/profile', voiceController.deleteProfile);

// POST /api/v1/voice/speak - Generate audio
router.post('/speak',
    validate(z.object({ body: z.object({ text: z.string().trim().min(1).max(1000) }) })),
    checkQuota('TTS_GENERATION'),
    voiceController.speak
);

module.exports = router;

