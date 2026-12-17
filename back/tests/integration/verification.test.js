const request = require('supertest');
const { User } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

jest.mock('../../src/services/ai/ai.factory', () => ({
    getProvider: jest.fn().mockReturnValue({
        generateText: jest.fn().mockResolvedValue(JSON.stringify({ sentiment: 'neutral', emotionalTone: {} })),
        generateEmbedding: jest.fn().mockResolvedValue([]),
    }),
}));

// Redis vacío: cada consulta va a la base de datos.
jest.mock('../../src/config/redis', () => ({
    getRedisClient: jest.fn().mockResolvedValue({
        get: jest.fn().mockResolvedValue(null),
        set: jest.fn().mockResolvedValue('OK'),
        setEx: jest.fn().mockResolvedValue('OK'),
        del: jest.fn().mockResolvedValue(1),
        json: { set: jest.fn() },
        ft: { search: jest.fn().mockResolvedValue({ documents: [] }) },
    }),
}));

const app = require('../../src/app');

describe('Verificación de contenido', () => {
    let user;
    let token;
    let post;

    beforeAll(async () => {
        const id = Date.now();
        user = await User.create({
            username: `verif_${id}`, email: `verif_${id}@example.com`, passwordHash: 'x', isActive: true,
        });
        token = signTestToken({ id: user.id, username: user.username });
        const res = await request(app)
            .post('/api/v1/posts')
            .set('Authorization', `Bearer ${token}`)
            .send({ content: 'Contenido original con certificado' })
            .expect(201);
        post = res.body.data;
    });

    afterAll(async () => {
        const { Post, ContentSignature } = require('../../src/models');
        if (user) {
            await Post.destroy({ where: { userId: user.id }, force: true });
            await ContentSignature.destroy({ where: { authorId: user.id } });
            await User.destroy({ where: { id: user.id }, force: true });
        }
    });

    it('gives each post a DNA', async () => {
        const res = await request(app).get(`/api/v1/verify/${post.id}/dna`).expect(200);
        expect(res.body.data.dna).toMatch(/^[a-f0-9]{64}$/);
        expect(res.body.data.dna).toBe(post.contentDNA);
    });

    it('verifies by post id and by DNA without signing in', async () => {
        const byId = await request(app).get(`/api/v1/verify/${post.id}`).expect(200);
        expect(byId.body.data).toMatchObject({
            contentId: post.id,
            contentDNA: post.contentDNA,
            status: 'verified',
            authenticityScore: 1,
            originalAuthor: user.username,
            originalSource: 'Nexus',
            modifications: [],
        });

        const byDna = await request(app).get(`/api/v1/verify/${post.contentDNA}`).expect(200);
        expect(byDna.body.data).toMatchObject({ contentId: post.id, status: 'verified' });
    });

    it('verifies the QR from the certificate, plain or as a link', async () => {
        await request(app).post('/api/v1/verify/qr').send({ qrData: post.contentDNA }).expect(200);
        const res = await request(app)
            .post('/api/v1/verify/qr')
            .send({ qrData: `https://nexus.app/verify/${post.contentDNA}` })
            .expect(200);
        expect(res.body.data.status).toBe('verified');
    });

    it('answers unknown content with the same shape', async () => {
        const res = await request(app).get(`/api/v1/verify/${'b'.repeat(64)}`).expect(404);
        expect(res.body.data).toMatchObject({ status: 'unknown', authenticityScore: 0, isValid: false });
    });

    it('rejects a QR that is not a Nexus certificate and a malformed reference', async () => {
        await request(app).post('/api/v1/verify/qr').send({ qrData: 'https://example.com/promo' }).expect(400);
        await request(app).get('/api/v1/verify/not-a-hash').expect(400);
    });
});
