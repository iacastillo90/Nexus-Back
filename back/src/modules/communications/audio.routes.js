const express = require('express');
const router = express.Router();
const audioController = require('./audio.controller');
const { authenticate } = require('../../middleware/auth');

/**
 * @fileoverview Rutas para la gestión de audio y TTS.
 * @module routes/audioRoutes
 */

/**
 * @route GET /api/v1/audio/post/:postId
 * @desc Obtiene el audio de un post (streaming).
 * @access Private. Generar audio tiene costo en el proveedor de TTS,
 * así que no se expone sin sesión.
 */
router.get('/post/:postId', authenticate, audioController.streamPostAudio);

/**
 * @route GET /api/v1/audio/voices
 * @desc Obtiene las voces disponibles.
 * @access Public
 */
router.get('/voices', audioController.getVoices);

// Rutas protegidas
router.delete('/post/:postId', authenticate, audioController.deletePostAudio);

module.exports = router;

