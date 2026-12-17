const express = require('express');
const router = express.Router();
const audioController = require('./audio.controller');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');

// El id va al nombre del archivo en disco, así que tiene que ser un UUID.
const postParam = validate(z.object({ params: z.object({ postId: z.string().uuid('Identificador no válido.') }) }));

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
router.get('/post/:postId', authenticate, postParam, audioController.streamPostAudio);

/**
 * @route GET /api/v1/audio/voices
 * @desc Obtiene las voces disponibles.
 * @access Public
 */
router.get('/voices', audioController.getVoices);

// Rutas protegidas
router.delete('/post/:postId', authenticate, postParam, audioController.deletePostAudio);

module.exports = router;

