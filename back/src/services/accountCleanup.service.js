/**
 * @fileoverview Lo que hay que borrar fuera de la base de datos cuando un
 * usuario elimina su cuenta: sus archivos en Cloudinary, su voz clonada en
 * ElevenLabs y los audios en caché de sus publicaciones.
 *
 * Se juntan los datos antes de borrar al usuario (después ya no existen) y se
 * limpian después. Si un servicio externo falla, la cuenta queda borrada
 * igual y el fallo queda en el log para repetirlo a mano.
 * @module services/accountCleanup
 */
const { Post, VoiceProfile } = require('../models');
const logger = require('../utils/logger');

/** Lo que se necesita saber del usuario antes de borrarlo. */
async function collect(userId) {
    const [voice, posts] = await Promise.all([
        VoiceProfile.findOne({ where: { userId }, attributes: ['elevenLabsVoiceId'] }),
        Post.findAll({ where: { userId }, attributes: ['id'], raw: true }),
    ]);
    return {
        userId,
        voiceId: voice ? voice.elevenLabsVoiceId : null,
        postIds: posts.map((p) => p.id),
    };
}

/**
 * Borra lo externo. Nunca lanza: devuelve qué pasó con cada parte.
 * @param {{ userId: string, voiceId: string|null, postIds: string[] }} plan
 */
async function run({ userId, voiceId, postIds }) {
    const media = require('../modules/media/media.service');
    const audio = require('../modules/communications/audio.service');
    const ElevenLabsProvider = require('./ai/providers/elevenlabs.provider');

    const steps = {
        media: () => media.purgeUserMedia(userId),
        voice: async () => {
            if (!voiceId) return false;
            // Las voces clonadas solo existen en ElevenLabs.
            return new ElevenLabsProvider().deleteVoice(voiceId);
        },
        audio: async () => {
            for (const id of postIds) await audio.deletePostAudio(id);
            return postIds.length;
        },
    };

    const names = Object.keys(steps);
    const results = await Promise.allSettled(names.map((n) => steps[n]()));
    const report = {};
    results.forEach((r, i) => {
        report[names[i]] = r.status === 'fulfilled' ? 'ok' : 'failed';
        if (r.status === 'rejected') {
            logger.error(`[AccountCleanup] ${names[i]} falló para el usuario ${userId}: ${r.reason && r.reason.message}`);
        }
    });
    return report;
}

module.exports = { collect, run };
