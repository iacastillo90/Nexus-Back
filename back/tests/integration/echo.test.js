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
const { User } = require('../../src/models');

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

