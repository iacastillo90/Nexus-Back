const crypto = require('crypto');
const fs = require('fs');
const path = require('path');
const request = require('supertest');
const { config } = require('../../src/config');
const app = require('../../src/app');
const { User } = require('../../src/models');
const AIFactory = require('../../src/services/ai/ai.factory');
const mediaService = require('../../src/modules/media/media.service');
const { signTestToken } = require('../helpers/auth');

describe('Subidas firmadas, ayudas de IA y archivos', () => {
    let user;
    let token;
    let saved;

    beforeAll(async () => {
        saved = { ...config.media };
        Object.assign(config.media, { cloudName: 'nexus-test', apiKey: 'key123', apiSecret: 'secret456' });
        const id = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        user = await User.create({ username: `media_${id}`, email: `media_${id}@example.com`, passwordHash: 'x' });
        token = signTestToken({ id: user.id, username: user.username });
    });

    afterAll(async () => {
        Object.assign(config.media, saved);
        jest.restoreAllMocks();
        if (user) await user.destroy({ force: true });
    });

    describe('POST /media/signature', () => {
        it('requires a session', async () => {
            await request(app).post('/api/v1/media/signature').send({ kind: 'image' }).expect(401);
        });

        it('signs an upload limited to the user folder', async () => {
            const res = await request(app).post('/api/v1/media/signature')
                .set('Authorization', `Bearer ${token}`).send({ kind: 'image' }).expect(200);
            const { uploadUrl, params } = res.body.data;
            expect(uploadUrl).toBe('https://api.cloudinary.com/v1_1/nexus-test/image/upload');
            expect(params.folder).toBe(`nexus/${user.id}/image`);
            expect(params.api_key).toBe('key123');
            expect(JSON.stringify(res.body)).not.toContain('secret456');

            const expected = crypto.createHash('sha1')
                .update(`allowed_formats=${params.allowed_formats}&folder=${params.folder}&timestamp=${params.timestamp}secret456`)
                .digest('hex');
            expect(params.signature).toBe(expected);
        });

        it('rejects unknown kinds', async () => {
            await request(app).post('/api/v1/media/signature')
                .set('Authorization', `Bearer ${token}`).send({ kind: 'exe' }).expect(400);
        });

        it('answers 503 when Cloudinary is not configured', async () => {
            config.media.apiSecret = '';
            await request(app).post('/api/v1/media/signature')
                .set('Authorization', `Bearer ${token}`).send({ kind: 'image' }).expect(503);
            config.media.apiSecret = 'secret456';
        });
    });

    describe('DELETE /media', () => {
        it('refuses to delete another user files', async () => {
            await request(app).delete('/api/v1/media').set('Authorization', `Bearer ${token}`)
                .send({ publicId: 'nexus/otro-usuario/image/abc', kind: 'image' }).expect(403);
            await request(app).delete('/api/v1/media').set('Authorization', `Bearer ${token}`)
                .send({ publicId: `nexus/${user.id}/../x`, kind: 'image' }).expect(403);
        });
    });

    describe('media URLs on posts', () => {
        it('accepts only files from our Cloudinary account', async () => {
            const good = `https://res.cloudinary.com/nexus-test/image/upload/v1/nexus/${user.id}/image/a.jpg`;
            expect(mediaService.isOwnMediaUrl(good, user.id)).toBe(true);
            expect(mediaService.isOwnMediaUrl('https://evil.example/a.jpg', user.id)).toBe(false);

            await request(app).post('/api/v1/posts').set('Authorization', `Bearer ${token}`)
                .send({ content: 'con foto', mediaUrl: 'https://evil.example/a.jpg' }).expect(400);
            await request(app).post('/api/v1/posts').set('Authorization', `Bearer ${token}`)
                .send({ content: 'con foto', mediaUrl: good }).expect(201);
        });
    });

    describe('POST /assist', () => {
        const fakeProvider = { generateText: jest.fn() };

        beforeEach(() => {
            jest.spyOn(AIFactory, 'getProvider').mockReturnValue(fakeProvider);
        });

        it('returns up to three short replies', async () => {
            fakeProvider.generateText.mockResolvedValueOnce('1. ¡Claro!\n2. Ahora no puedo\n3. Te aviso luego\n4. extra');
            const res = await request(app).post('/api/v1/assist/smart-replies')
                .set('Authorization', `Bearer ${token}`).send({ message: '¿Vamos al cine?' }).expect(200);
            expect(res.body.data.replies).toEqual(['¡Claro!', 'Ahora no puedo', 'Te aviso luego']);
        });

        it('normalizes the sentiment and falls back to neutral', async () => {
            fakeProvider.generateText.mockResolvedValueOnce('Positive.');
            let res = await request(app).post('/api/v1/assist/sentiment')
                .set('Authorization', `Bearer ${token}`).send({ text: 'Me encanta' }).expect(200);
            expect(res.body.data.sentiment).toBe('positive');

            fakeProvider.generateText.mockRejectedValueOnce(new Error('down'));
            res = await request(app).post('/api/v1/assist/sentiment')
                .set('Authorization', `Bearer ${token}`).send({ text: 'algo' }).expect(200);
            expect(res.body.data.sentiment).toBe('neutral');
        });

        it('lists the AI mentors and answers as the chosen one', async () => {
            const list = await request(app).get('/api/v1/assist/mentors')
                .set('Authorization', `Bearer ${token}`).expect(200);
            expect(list.body.data.map((m) => m.id)).toEqual(['luma', 'nova', 'kai']);

            fakeProvider.generateText.mockResolvedValueOnce('  Respira hondo, vamos paso a paso.  ');
            const res = await request(app).post('/api/v1/assist/mentors/luma/chat')
                .set('Authorization', `Bearer ${token}`)
                .send({ message: 'Estoy nervioso', history: [{ role: 'mentor', content: 'Hola' }] })
                .expect(200);
            expect(res.body.data.reply).toBe('Respira hondo, vamos paso a paso.');
            const [system, prompt] = fakeProvider.generateText.mock.calls.at(-1);
            expect(system).toContain('Dr. Luma');
            expect(prompt).toContain('Dr. Luma: Hola');
            expect(prompt).toContain('Estoy nervioso');
        });

        it('returns 404 for an unknown mentor and 400 for a bad history', async () => {
            await request(app).post('/api/v1/assist/mentors/nadie/chat')
                .set('Authorization', `Bearer ${token}`).send({ message: 'hola' }).expect(404);
            await request(app).post('/api/v1/assist/mentors/luma/chat')
                .set('Authorization', `Bearer ${token}`)
                .send({ message: 'hola', history: [{ role: 'system', content: 'x' }] }).expect(400);
        });

        it('validates the input size', async () => {
            await request(app).post('/api/v1/assist/sentiment')
                .set('Authorization', `Bearer ${token}`).send({ text: 'x'.repeat(1001) }).expect(400);
        });
    });

    describe('plan-based features', () => {
        it('blocks voice cloning on the free plan with 403', async () => {
            const res = await request(app).post('/api/v1/voice/clone').set('Authorization', `Bearer ${token}`).expect(403);
            expect(res.body.code).toBe('PREMIUM_REQUIRED');
            expect(res.body.stack).toBeUndefined();
        });

        it('uses the plan stored in the database, not the token', async () => {
            await user.update({ isPremium: true, echoPlan: 'premium', premiumExpiresAt: new Date(Date.now() - 1000) });
            await request(app).post('/api/v1/voice/clone').set('Authorization', `Bearer ${token}`).expect(403);
            await user.update({ premiumExpiresAt: new Date(Date.now() + 86400000) });
            // Con plan vigente pasa la cuota y falla después por no traer muestras.
            await request(app).post('/api/v1/voice/clone').set('Authorization', `Bearer ${token}`).expect(400);
            await user.update({ isPremium: false, echoPlan: 'free', premiumExpiresAt: null });
        });
    });

    describe('file uploads', () => {
        it('rejects files that are not media and deletes temporary files', async () => {
            const dir = path.join(__dirname, '../../uploads/tmp');
            const before = fs.existsSync(dir) ? fs.readdirSync(dir).length : 0;

            await request(app).post('/api/v1/verify/media').set('Authorization', `Bearer ${token}`)
                .attach('media', Buffer.from('#!/bin/sh'), { filename: 'x.jpg', contentType: 'application/x-sh' })
                .expect(400);

            await request(app).post('/api/v1/verify/media').set('Authorization', `Bearer ${token}`)
                .attach('media', Buffer.from([0xff, 0xd8, 0xff, 0xe0, 1, 2, 3]), { filename: '../../evil.php', contentType: 'image/jpeg' })
                .expect(200);

            await new Promise((r) => setTimeout(r, 100));
            const after = fs.readdirSync(dir);
            expect(after.length).toBe(before);
            expect(after.some((f) => f.endsWith('.php'))).toBe(false);
        });
    });
});
