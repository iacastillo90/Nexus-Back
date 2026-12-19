/**
 * Subidas firmadas a Cloudinary.
 *
 * La app ya no lleva la clave secreta: pide una firma al backend, sube el
 * archivo directo a Cloudinary con esa firma y la firma solo vale para la
 * carpeta del usuario, el tipo pedido y unos minutos.
 */
const crypto = require('crypto');
const { config } = require('../../config');
const { ValidationError, ForbiddenError, ExternalAPIError } = require('../../utils/errors');

const RESOURCE = {
    image: { resourceType: 'image', formats: 'jpg,jpeg,png,webp,gif,heic' },
    video: { resourceType: 'video', formats: 'mp4,mov,webm' },
    audio: { resourceType: 'video', formats: 'mp3,m4a,aac,wav,ogg,webm' }, // Cloudinary trata el audio como video
};

/** Cloudinary: sha1 de los parámetros ordenados + el secreto. */
function sign(params, secret) {
    const toSign = Object.keys(params)
        .filter((k) => params[k] !== undefined && params[k] !== '')
        .sort()
        .map((k) => `${k}=${params[k]}`)
        .join('&');
    return crypto.createHash('sha1').update(toSign + secret).digest('hex');
}

function credentials() {
    const { cloudName, apiKey, apiSecret } = config.media;
    if (!cloudName || !apiKey || !apiSecret) {
        const err = new ExternalAPIError('Las subidas de archivos no están configuradas.');
        err.statusCode = 503;
        throw err;
    }
    return { cloudName, apiKey, apiSecret };
}

/** Carpeta propia del usuario: todo lo que sube queda bajo ella. */
const userFolder = (userId) => `nexus/${userId}`;

/**
 * Parámetros firmados para una subida directa.
 * @param {string} userId
 * @param {'image'|'video'|'audio'} kind
 */
function createUploadSignature(userId, kind) {
    const spec = RESOURCE[kind];
    if (!spec) throw new ValidationError('Tipo de archivo no permitido.');
    const { cloudName, apiKey, apiSecret } = credentials();

    const params = {
        timestamp: Math.floor(Date.now() / 1000),
        folder: `${userFolder(userId)}/${kind}`,
        allowed_formats: spec.formats,
    };
    return {
        uploadUrl: `https://api.cloudinary.com/v1_1/${cloudName}/${spec.resourceType}/upload`,
        params: { ...params, api_key: apiKey, signature: sign(params, apiSecret) },
        maxBytes: config.media.maxBytes,
    };
}

/**
 * ¿La URL es de nuestra cuenta de Cloudinary y de la carpeta del usuario?
 * Sirve para no aceptar en publicaciones enlaces a otros sitios.
 */
function isOwnMediaUrl(url, userId) {
    const { cloudName } = config.media;
    if (!cloudName || typeof url !== 'string') return false;
    try {
        const u = new URL(url);
        return u.protocol === 'https:'
            && u.hostname === 'res.cloudinary.com'
            && u.pathname.startsWith(`/${cloudName}/`)
            && u.pathname.includes(`/${userFolder(userId)}/`);
    } catch {
        return false;
    }
}

/**
 * Borra un archivo del usuario en Cloudinary.
 * @param {string} userId
 * @param {string} publicId
 * @param {'image'|'video'|'audio'} kind
 */
async function destroy(userId, publicId, kind) {
    const spec = RESOURCE[kind];
    if (!spec) throw new ValidationError('Tipo de archivo no permitido.');
    if (typeof publicId !== 'string' || !publicId.startsWith(`${userFolder(userId)}/`) || publicId.includes('..')) {
        throw new ForbiddenError('Solo puedes borrar tus propios archivos.');
    }
    const { cloudName, apiKey, apiSecret } = credentials();
    const params = { public_id: publicId, timestamp: Math.floor(Date.now() / 1000) };
    const body = new URLSearchParams({ ...params, api_key: apiKey, signature: sign(params, apiSecret) });

    const res = await fetch(`https://api.cloudinary.com/v1_1/${cloudName}/${spec.resourceType}/destroy`, {
        method: 'POST',
        body,
        signal: AbortSignal.timeout(10000),
    });
    const data = await res.json().catch(() => ({}));
    if (!res.ok) throw new ExternalAPIError('No se pudo borrar el archivo.');
    return { deleted: data.result === 'ok' };
}

/**
 * Borra todo lo que el usuario subió (imágenes, videos y audios), para
 * cuando elimina su cuenta. Sin Cloudinary configurado no hace nada.
 * @param {string} userId
 * @returns {Promise<number>} Archivos borrados.
 */
async function purgeUserMedia(userId) {
    const { cloudName, apiKey, apiSecret } = config.media;
    if (!cloudName || !apiKey || !apiSecret) return 0;
    const auth = `Basic ${Buffer.from(`${apiKey}:${apiSecret}`).toString('base64')}`;
    const prefix = `${userFolder(userId)}/`;
    let deleted = 0;

    // Cloudinary borra hasta 1000 por llamada y avisa con `partial` si quedan.
    for (const resourceType of ['image', 'video']) {
        for (let round = 0; round < 20; round += 1) {
            const url = `https://api.cloudinary.com/v1_1/${cloudName}/resources/${resourceType}/upload`
                + `?prefix=${encodeURIComponent(prefix)}`;
            const res = await fetch(url, {
                method: 'DELETE',
                headers: { Authorization: auth },
                signal: AbortSignal.timeout(15000),
            });
            const data = await res.json().catch(() => ({}));
            if (!res.ok) throw new ExternalAPIError('No se pudieron borrar los archivos del usuario.');
            deleted += Object.values(data.deleted || {}).filter((v) => v === 'deleted').length;
            if (!data.partial) break;
        }
    }
    return deleted;
}

module.exports = { createUploadSignature, destroy, isOwnMediaUrl, sign, userFolder, purgeUserMedia };
