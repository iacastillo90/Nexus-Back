/**
 * Verificación pública de contenido: cualquiera puede comprobar si algo
 * se publicó de verdad en Nexus, por su ADN, su id o el QR del certificado.
 */
const contentDNAService = require('./contentDNA.service');
const view = require('./verification.view');
const { NotFoundError, ValidationError } = require('../../utils/errors');
const logger = require('../../utils/logger');

function send(res, result) {
    // 404 cuando no se encuentra, pero con la misma forma para que la app lo muestre.
    res.status(result.status === 'verified' ? 200 : 404).json({ success: result.status === 'verified', data: result, ...result });
}

/** GET /verify/:ref — ref es el ADN (64 hex) o el id de la publicación. */
async function verifyContent(req, res, next) {
    try {
        const { ref } = req.params;
        if (!view.isDna(ref) && !view.isPostId(ref)) {
            throw new ValidationError('Usa el código de verificación o el id de la publicación.');
        }
        send(res, await view.verify(ref));
    } catch (error) {
        next(error);
    }
}

/** POST /verify/qr — lo que leyó el escáner. */
async function verifyQr(req, res, next) {
    try {
        const dna = view.dnaFromQr(req.body && req.body.qrData);
        if (!dna) throw new ValidationError('Este QR no es un certificado de Nexus.');
        send(res, await view.verify(dna));
    } catch (error) {
        next(error);
    }
}

/** GET /verify/:ref/dna — el ADN para mostrar en el certificado. */
async function getDna(req, res, next) {
    try {
        const dna = await view.dnaOf(req.params.ref);
        if (!dna) throw new NotFoundError('Esta publicación no tiene certificado.');
        res.json({ success: true, data: { dna }, dna });
    } catch (error) {
        next(error);
    }
}

/** POST /verify/media — ¿este archivo ya se publicó en Nexus? */
async function checkMediaDuplicate(req, res, next) {
    try {
        if (!req.file) throw new ValidationError('Adjunta el archivo a revisar en el campo "media".');
        logger.info('[VerificationController] Checking media duplicate', { userId: req.user.id, size: req.file.size });
        const result = await contentDNAService.detectDuplicateMedia(req.file.path);
        const data = { isDuplicate: result.isDuplicate, ...(result.isDuplicate && { originalDna: result.originalDna }) };
        res.json({ success: true, data, ...data });
    } catch (error) {
        next(error);
    }
}

module.exports = { verifyContent, verifyQr, getDna, checkMediaDuplicate };
