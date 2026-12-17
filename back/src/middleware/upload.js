/**
 * Subidas de archivos con multer.
 *
 * - Guarda fuera del código, en `uploads/<carpeta>` (o UPLOAD_DIR).
 * - El nombre en disco es aleatorio y la extensión sale del tipo permitido,
 *   nunca del nombre que manda el cliente.
 * - Solo acepta los tipos de cada caso y rechaza el resto con 400.
 * - `cleanupUploads` borra los archivos temporales al terminar la respuesta.
 */
const multer = require('multer');
const path = require('path');
const fs = require('fs');
const crypto = require('crypto');
const config = require('../config');
const { ValidationError } = require('../utils/errors');

const BASE_DIR = config.env.UPLOAD_DIR || path.join(__dirname, '../../uploads');

const IMAGE_TYPES = {
    'image/jpeg': '.jpg',
    'image/png': '.png',
    'image/webp': '.webp',
    'image/gif': '.gif',
    'image/heic': '.heic',
};
const VIDEO_TYPES = {
    'video/mp4': '.mp4',
    'video/quicktime': '.mov',
    'video/webm': '.webm',
};
const AUDIO_TYPES = {
    'audio/mpeg': '.mp3',
    'audio/mp4': '.m4a',
    'audio/x-m4a': '.m4a',
    'audio/aac': '.aac',
    'audio/wav': '.wav',
    'audio/x-wav': '.wav',
    'audio/webm': '.webm',
    'audio/ogg': '.ogg',
};

/**
 * @param {object} opts
 * @param {string} opts.folder - Subcarpeta dentro de uploads.
 * @param {Record<string,string>} opts.types - Tipo MIME permitido → extensión.
 * @param {number} [opts.maxBytes] - Tamaño máximo por archivo.
 * @param {number} [opts.maxFiles] - Cantidad máxima de archivos.
 */
function createUpload({ folder, types, maxBytes = 10 * 1024 * 1024, maxFiles = 1 }) {
    const dir = path.join(BASE_DIR, folder);
    fs.mkdirSync(dir, { recursive: true });

    return multer({
        storage: multer.diskStorage({
            destination: (req, file, cb) => cb(null, dir),
            filename: (req, file, cb) => cb(null, crypto.randomUUID() + types[file.mimetype]),
        }),
        limits: { fileSize: maxBytes, files: maxFiles, fields: 10, parts: maxFiles + 10 },
        fileFilter: (req, file, cb) => {
            if (Object.prototype.hasOwnProperty.call(types, file.mimetype)) return cb(null, true);
            cb(new ValidationError('Tipo de archivo no permitido.'));
        },
    });
}

/**
 * Convierte los errores de multer (tamaño, cantidad) en 400 legibles.
 * @param {import('multer').Multer} upload
 * @param {'single'|'array'} kind
 * @param {string} field
 * @param {number} [max]
 */
function handle(upload, kind, field, max) {
    const mw = kind === 'array' ? upload.array(field, max) : upload.single(field);
    return (req, res, next) => mw(req, res, (err) => {
        if (!err) return next();
        if (err instanceof multer.MulterError) {
            return next(new ValidationError(err.code === 'LIMIT_FILE_SIZE'
                ? 'El archivo es demasiado grande.'
                : 'Archivo inválido.'));
        }
        next(err);
    });
}

/** Borra los archivos subidos cuando la respuesta termina. */
function cleanupUploads(req, res, next) {
    res.on('finish', () => {
        const files = [].concat(req.file || [], req.files || []);
        for (const f of files) fs.promises.unlink(f.path).catch(() => {});
    });
    next();
}

const mediaUpload = createUpload({ folder: 'tmp', types: { ...IMAGE_TYPES, ...VIDEO_TYPES }, maxBytes: 50 * 1024 * 1024 });
const voiceSampleUpload = createUpload({ folder: 'samples', types: AUDIO_TYPES, maxBytes: 10 * 1024 * 1024, maxFiles: 5 });

module.exports = {
    createUpload,
    handle,
    cleanupUploads,
    mediaUpload,
    voiceSampleUpload,
    IMAGE_TYPES,
    VIDEO_TYPES,
    AUDIO_TYPES,
};
