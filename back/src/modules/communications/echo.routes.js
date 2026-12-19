/**
 * @fileoverview Echo: ayudas de IA sobre lo que uno publica y responde.
 * Predice cómo puede recibirse un borrador, sugiere una respuesta con tu
 * estilo y resume los comentarios de una publicación.
 * @module routes/echo
 */
const express = require('express');
const { z } = require('zod');
const echoController = require('./echo.controller');
const authMiddleware = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { cacheMiddleware } = require('../../middleware/cache');
const { checkQuota } = require('../../middleware/quota.middleware');

const router = express.Router();
router.use(authMiddleware.authenticate);

const predictSchema = z.object({
    body: z.object({ content: z.string().trim().min(1, 'Escribe el texto que quieres revisar.').max(5000, 'El texto es demasiado largo.') }),
});

const autoReplySchema = z.object({
    body: z.object({
        senderId: z.string().uuid('Identificador no válido.'),
        messageContent: z.string().trim().min(1, 'Falta el mensaje a responder.').max(1000, 'El mensaje es demasiado largo.'),
    }),
});

const summarizeSchema = z.object({
    params: z.object({ postId: z.string().uuid('Identificador no válido.') }),
});

/** POST /api/v1/echo/predict — cómo puede recibirse un borrador. */
router.post('/predict', validate(predictSchema), checkQuota('ECHO_PREDICTIONS'), echoController.predictReaction);

/** POST /api/v1/echo/auto-reply — una respuesta sugerida con tu estilo (no se envía). */
router.post('/auto-reply', validate(autoReplySchema), checkQuota('AUTO_REPLY'), echoController.autoReply);

/** GET /api/v1/echo/summarize/:postId — resumen de los comentarios (caché 5 min por persona). */
router.get('/summarize/:postId',
    validate(summarizeSchema),
    checkQuota('ECHO_PREDICTIONS'),
    cacheMiddleware((req) => `echo:summary:${req.params.postId}:${req.user.id}`, 300),
    echoController.summarizeComments
);

module.exports = router;
