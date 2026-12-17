const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const mediaService = require('./media.service');

const router = express.Router();
router.use(authenticate);

const kind = z.enum(['image', 'video', 'audio']);

/** POST /api/v1/media/signature — firma para subir un archivo a Cloudinary. */
router.post('/signature',
    validate(z.object({ body: z.object({ kind }) })),
    (req, res, next) => {
        try {
            res.json({ success: true, data: mediaService.createUploadSignature(req.user.id, req.body.kind) });
        } catch (err) {
            next(err);
        }
    });

/** DELETE /api/v1/media — borra un archivo propio. */
router.delete('/',
    validate(z.object({ body: z.object({ publicId: z.string().min(1).max(255), kind }) })),
    async (req, res, next) => {
        try {
            res.json({ success: true, data: await mediaService.destroy(req.user.id, req.body.publicId, req.body.kind) });
        } catch (err) {
            next(err);
        }
    });

module.exports = router;
