const request = require('supertest');
const app = require('../../src/app');
const { User, VoiceProfile } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');
const AIFactory = require('../../src/services/ai/ai.factory');
const voiceService = require('../../src/modules/communications/voice.service');
const path = require('path');
const fs = require('fs');

// Mock AIFactory
jest.mock('../../src/services/ai/ai.factory');

// Mock QuotaService to avoid Redis dependency
jest.mock('../../src/services/quota.service', () => ({
    checkQuota: jest.fn().mockResolvedValue(true),
    getUsage: jest.fn().mockResolvedValue(0)
}));

const generateToken = (user) => {
    return signTestToken(
        { id: user.id, username: user.username, role: user.role },
        process.env.JWT_SECRET || 'default_secret_do_not_use_in_prod',
        { expiresIn: '1h' }
    );
};

describe('Voice Cloning Integration', () => {
    let authToken;
    let user;
    let mockProvider;

    beforeAll(async () => {
        // Create test user
        const uniqueId = Date.now();
        user = await User.create({
            username: `voiceuser_${uniqueId}`,
            email: `voice_${uniqueId}@example.com`,
            passwordHash: 'hashedpassword',
            isActive: true,
            isVerified: true,
            echoEnabled: true,
            echoPlan: 'creator'
        });

        authToken = generateToken(user);

        // Setup mock provider
        mockProvider = {
            generateAudio: jest.fn().mockResolvedValue(Buffer.from('mock_audio_data')),
            addVoice: jest.fn().mockResolvedValue('mock_elevenlabs_voice_id')
        };

        AIFactory.getProvider.mockReturnValue(mockProvider);

        // Ensure uploads directory exists for tests
        const uploadDir = 'uploads/samples/';
        if (!fs.existsSync(uploadDir)) {
            fs.mkdirSync(uploadDir, { recursive: true });
        }
    });

    afterAll(async () => {
        if (user) {
            await VoiceProfile.destroy({ where: { userId: user.id } });
            await User.destroy({ where: { id: user.id } });
        }
    });

    describe('POST /api/v1/voice/clone', () => {
        it('returns null before any voice is cloned and 400 without samples', async () => {
            const none = await request(app)
                .get('/api/v1/voice/profile')
                .set('Authorization', `Bearer ${authToken}`);
            expect(none.status).toBe(200);
            expect(none.body.data).toBeNull();

            const empty = await request(app)
                .post('/api/v1/voice/clone')
                .set('Authorization', `Bearer ${authToken}`)
                .field('name', 'Sin muestras');
            expect(empty.status).toBe(400);
        });

        it('refuses to clone without the express consent for the voice', async () => {
            const filePath = path.join('uploads/samples/', 'test_no_consent.mp3');
            fs.writeFileSync(filePath, 'dummy content');
            const res = await request(app)
                .post('/api/v1/voice/clone')
                .set('Authorization', `Bearer ${authToken}`)
                .field('name', 'Sin permiso')
                .attach('samples', filePath);
            expect(res.status).toBe(400);
            expect(res.body.message).toMatch(/autorizar/);
            expect(mockProvider.addVoice).not.toHaveBeenCalled();
            expect(await VoiceProfile.count({ where: { userId: user.id } })).toBe(0);
            if (fs.existsSync(filePath)) fs.unlinkSync(filePath);
        });

        it('should create a voice profile', async () => {
            // Create a dummy file
            const filePath = path.join('uploads/samples/', 'test_sample.mp3');
            fs.writeFileSync(filePath, 'dummy content');

            const res = await request(app)
                .post('/api/v1/voice/clone')
                .set('Authorization', `Bearer ${authToken}`)
                .field('name', 'My Test Voice')
                .field('consent', 'true')
                .attach('samples', filePath);

            expect(res.status).toBe(200);
            expect(res.body.success).toBe(true);
            expect(res.body.data).not.toHaveProperty('elevenLabsVoiceId');
            expect(res.body.data.status).toBe('ready');

            const status = await request(app)
                .get('/api/v1/voice/profile')
                .set('Authorization', `Bearer ${authToken}`);
            expect(status.status).toBe(200);
            expect(status.body.data.status).toBe('ready');

            // Verify DB
            const profile = await VoiceProfile.findOne({ where: { userId: user.id } });
            expect(profile).toBeDefined();
            expect(profile.elevenLabsVoiceId).toBe('mock_elevenlabs_voice_id');
            expect(profile.consentAt).toBeInstanceOf(Date);

            // Cleanup
            fs.unlinkSync(filePath);
        });
    });

    describe('DELETE /api/v1/voice/profile', () => {
        it('deletes the cloned voice here and in ElevenLabs', async () => {
            const ElevenLabsProvider = require('../../src/services/ai/providers/elevenlabs.provider');
            const spy = jest.spyOn(ElevenLabsProvider.prototype, 'deleteVoice').mockResolvedValue(true);
            await VoiceProfile.findOrCreate({
                where: { userId: user.id },
                defaults: { elevenLabsVoiceId: 'voz-a-borrar', status: 'ready', consentAt: new Date() },
            });

            const res = await request(app)
                .delete('/api/v1/voice/profile')
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(res.body.data.deleted).toBe(true);
            expect(spy).toHaveBeenCalledWith(expect.any(String));
            expect(await VoiceProfile.count({ where: { userId: user.id } })).toBe(0);

            const again = await request(app)
                .delete('/api/v1/voice/profile')
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(again.body.data.deleted).toBe(false);
            spy.mockRestore();
        });
    });

    describe('POST /api/v1/voice/speak', () => {
        it('should generate audio', async () => {
            const res = await request(app)
                .post('/api/v1/voice/speak')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ text: 'Hello world' });

            expect(res.status).toBe(200);
            expect(res.header['content-type']).toBe('audio/mpeg');
            expect(res.body).toBeDefined();
        });

        it('should use cache on second request', async () => {
            // First request (already done above, but let's do explicit check)
            mockProvider.generateAudio.mockClear();
            // Texto único para no depender de archivos de caché de corridas anteriores
            const text = `Cache test ${Date.now()}`;

            await request(app)
                .post('/api/v1/voice/speak')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ text });

            expect(mockProvider.generateAudio).toHaveBeenCalledTimes(1);

            // Second request - should hit cache
            await request(app)
                .post('/api/v1/voice/speak')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ text });

            expect(mockProvider.generateAudio).toHaveBeenCalledTimes(1); // Call count should NOT increase
        });
    });
});

