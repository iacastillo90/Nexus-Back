const request = require('supertest');
const { signTestToken } = require('../helpers/auth');
const logger = require('../../src/utils/logger');

const mockProvider = {
    generateText: jest.fn(),
    generateEmbedding: jest.fn().mockResolvedValue([0.1, 0.2, 0.3])
};

jest.mock('../../src/services/ai/ai.factory', () => ({
    getProvider: jest.fn(() => mockProvider)
}));

jest.mock('../../src/services/ai/vector.service', () => ({
    searchByUser: jest.fn().mockResolvedValue([])
}));

jest.mock('../../src/services/quota.service', () => ({
    checkQuota: jest.fn().mockResolvedValue(true)
}));

const app = require('../../src/app');
const { User, Post, Comment, Block } = require('../../src/models');

describe('Echo Features Integration', () => {
    let user;
    let authToken;

    beforeAll(async () => {
        const uniqueId = Date.now();
        user = await User.create({
            username: `echo_${uniqueId}`,
            email: `echo_${uniqueId}@example.com`,
            passwordHash: 'hashedpassword',
            isActive: true,
            isVerified: true
        });
        authToken = signTestToken(
            { id: user.id, username: user.username, role: user.role },
            process.env.JWT_SECRET,
            { expiresIn: '1h' }
        );
    });

    afterAll(async () => {
        if (user) await User.destroy({ where: { id: user.id } });
    });

    beforeEach(() => {
        mockProvider.generateText.mockReset();
    });

    describe('POST /api/v1/echo/predict', () => {
        it('should predict post reactions successfully', async () => {
            mockProvider.generateText.mockResolvedValueOnce(
                JSON.stringify({ estimatedLikes: 12, estimatedComments: 3, sentiment: 'positive', advice: 'Post it' })
            );

            const res = await request(app)
                .post('/api/v1/echo/predict')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ content: 'This is a test post about happiness' });

            if (res.status !== 200) {
                logger.error('[EchoTest] Predict Error:', { body: res.body });
            }
            expect(res.status).toBe(200);

            expect(res.body.success).toBe(true);
            expect(res.body.data).toHaveProperty('estimatedLikes');
            expect(res.body.data).toHaveProperty('sentiment');
            expect(res.body.data.sentiment).toBe('positive');
        });

    });

    it('rejects an empty draft with a Spanish message', async () => {
        const res = await request(app)
            .post('/api/v1/echo/predict')
            .set('Authorization', `Bearer ${authToken}`)
            .send({ content: '   ' })
            .expect(400);
        expect(JSON.stringify(res.body)).toMatch(/Escribe el texto/);
    });

    describe('GET /api/v1/echo/summarize/:postId', () => {
        let other;
        let otherToken;
        beforeAll(async () => {
            other = await User.create({ username: `echo_o_${Date.now()}`, email: `echo_o_${Date.now()}@example.com`, passwordHash: 'x' });
            otherToken = signTestToken({ id: other.id, username: other.username });
        });
        afterAll(async () => {
            await User.destroy({ where: { id: other.id }, force: true });
        });

        it('summarizes visible comments and leaves out blocked accounts', async () => {
            const post = await Post.create({ userId: user.id, content: 'Pregunta abierta', visibility: 'PUBLIC' });
            await Comment.create({ postId: post.id, userId: user.id, content: 'Me encanta' });
            await Comment.create({ postId: post.id, userId: other.id, content: 'No estoy de acuerdo' });
            await Block.create({ blockerId: user.id, blockedId: other.id });
            mockProvider.generateText.mockResolvedValueOnce(JSON.stringify({ summary: 'Gusta.', keyPoints: ['Le gusta'], sentiment: 'happy' }));

            const res = await request(app)
                .get(`/api/v1/echo/summarize/${post.id}`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(res.body.data).toMatchObject({ summary: 'Gusta.', sentiment: 'neutral', commentCount: 1 });
            expect(mockProvider.generateText.mock.calls[0][1]).not.toMatch(/No estoy de acuerdo/);
            await Block.destroy({ where: { blockerId: user.id } });
        });

        it('does not summarize a post the viewer cannot see', async () => {
            const hidden = await Post.create({ userId: user.id, content: 'Solo yo', visibility: 'PRIVATE' });
            await request(app)
                .get(`/api/v1/echo/summarize/${hidden.id}`)
                .set('Authorization', `Bearer ${otherToken}`)
                .expect(404);
            await request(app)
                .get('/api/v1/echo/summarize/no-es-un-id')
                .set('Authorization', `Bearer ${otherToken}`)
                .expect(400);
        });
    });

    describe('POST /api/v1/echo/auto-reply', () => {
        it('should generate auto-reply', async () => {
            mockProvider.generateText.mockResolvedValueOnce("Thanks for reaching out!");

            const res = await request(app)
                .post('/api/v1/echo/auto-reply')
                .set('Authorization', `Bearer ${authToken}`)
                .send({
                    senderId: '123e4567-e89b-12d3-a456-426614174000', // Mock UUID
                    messageContent: 'Hello there!'
                });

            if (res.status !== 200) {
                logger.error('[EchoTest] Auto-reply Error:', { body: res.body });
            }
            expect(res.status).toBe(200);

            expect(res.body.success).toBe(true);
            expect(res.body.data.reply).toBe("Thanks for reaching out!");
        });
    });
});

