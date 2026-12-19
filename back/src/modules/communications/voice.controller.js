const voiceService = require('./voice.service');
const { ValidationError } = require('../../utils/errors');

/** Lo que la app necesita saber de la voz, sin el identificador del proveedor. */
const present = (profile) => profile && {
    status: profile.status,
    updatedAt: profile.updatedAt,
};

class VoiceController {
    /**
     * Clona la voz del usuario.
     * 
     * Recibe muestras de audio (archivos) y crea un perfil de voz
     * utilizando el proveedor de IA configurado (ej. ElevenLabs).
     * 
     * @param {Object} req - Express request
     * @param {Object} res - Express response
     * @param {Function} next - Express next middleware
     */
    async cloneVoice(req, res, next) {
        try {
            const { name } = req.body || {};
            const userId = req.user.id;

            // Assuming files are uploaded via multer and available in req.files
            const samplePaths = req.files ? req.files.map(f => f.path) : [];

            if (samplePaths.length === 0) {
                throw new ValidationError('Graba al menos una muestra de voz.');
            }

            const voiceName = typeof name === 'string' && name.trim() ? name.trim().slice(0, 50) : 'Mi voz';
            const profile = await voiceService.createVoiceProfile(userId, voiceName, samplePaths);

            res.status(200).json({ success: true, data: present(profile) });
        } catch (error) {
            next(error);
        }
    }

    /** Borra la voz clonada del usuario, aquí y en ElevenLabs. */
    async deleteProfile(req, res, next) {
        try {
            const deleted = await voiceService.deleteProfile(req.user.id);
            res.json({ success: true, data: { deleted } });
        } catch (error) {
            next(error);
        }
    }

    /** Estado de la voz clonada del usuario, o null si aún no tiene. */
    async getProfile(req, res, next) {
        try {
            const profile = await voiceService.getProfile(req.user.id);
            res.json({ success: true, data: present(profile) || null });
        } catch (error) {
            next(error);
        }
    }

    /**
     * Genera audio a partir de texto (TTS) usando la voz clonada.
     * 
     * @param {Object} req - Express request
     * @param {Object} res - Express response
     * @param {Function} next - Express next middleware
     */
    async speak(req, res, next) {
        try {
            const { text } = req.body;
            const userId = req.user.id;

            if (!text) throw new ValidationError('Escribe el texto que quieres escuchar.');

            const audioBuffer = await voiceService.generateAudio(userId, text);

            res.set({
                'Content-Type': 'audio/mpeg',
                'Content-Length': audioBuffer.length
            });
            res.send(audioBuffer);
        } catch (error) {
            next(error);
        }
    }
}

module.exports = new VoiceController();

