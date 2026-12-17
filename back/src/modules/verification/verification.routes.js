const express = require('express');
const { z } = require('zod');
const verificationController = require('./verification.controller');
const authMiddleware = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { mediaUpload, handle, cleanupUploads } = require('../../middleware/upload');
const { cacheMiddleware } = require('../../middleware/cache');

const router = express.Router();

/** POST /verify/media — ¿el archivo ya existe en Nexus? (requiere sesión) */
router.post('/media',
    authMiddleware.authenticate,
    cleanupUploads,
    handle(mediaUpload, 'single', 'media'),
    verificationController.checkMediaDuplicate
);

/** POST /verify/qr — verifica lo que leyó el escáner (público). */
router.post('/qr',
    validate(z.object({ body: z.object({ qrData: z.string().trim().min(1).max(2048) }) })),
    verificationController.verifyQr
);

/** GET /verify/:ref/dna — ADN de una publicación (público). */
router.get('/:ref/dna', verificationController.getDna);

/**
 * GET /verify/:ref — verifica por ADN o id de publicación (público).
 * Solo se guardan en caché las respuestas 2xx, una hora.
 */
router.get('/:ref',
    cacheMiddleware((req) => `verify:${req.params.ref}`, 3600),
    verificationController.verifyContent
);

module.exports = router;
