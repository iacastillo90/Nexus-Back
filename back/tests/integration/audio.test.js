const request = require('supertest');
const { signTestToken } = require('../helpers/auth');
const app = require('../../src/app');

// Mock Redis
jest.mock('../../src/config/redis', () => {
    const mRedisClient = {
        connect: jest.fn(),
        duplicate: jest.fn().mockReturnThis(),
        sAdd: jest.fn(),
        sRem: jest.fn(),
        sCard: jest.fn().mockResolvedValue(0),
        del: jest.fn(),
        json: { set: jest.fn() },
        ft: { search: jest.fn(), info: jest.fn(), create: jest.fn() },
        on: jest.fn(),
    };
    return {
        getRedisClient: jest.fn(() => Promise.resolve(mRedisClient)),
        initVectorIndex: jest.fn()
    };
});

jest.mock('../../src/services/embedding.service', () => ({
    generateEmbedding: jest.fn()
}));

// Mock OpenAI TTS
jest.mock('openai', () => {
    return jest.fn().mockImplementation(() => ({
        audio: {
            speech: {
                create: jest.fn().mockResolvedValue({
                    arrayBuffer: jest.fn().mockResolvedValue(Buffer.from('fake-audio-data'))
                })
            }
        },
        embeddings: {
            create: jest.fn().mockResolvedValue({
                data: [{ embedding: [0.1, 0.2, 0.3] }]
            })
        }
    }));
});

describe('Audio Integration', () => {
    let token;
    let userId;
    let postId;

    let user;
    let post;

    beforeAll(async () => {
        const { User, Role, Post } = require('../../src/models');

        const [role] = await Role.findOrCreate({
            where: { name: 'user' },
            defaults: { description: 'Standard user' }
        });

        const uniqueId = Date.now();
        user = await User.create({
            username: `audiouser_${uniqueId}`,
            email: `audio_${uniqueId}@example.com`,
            passwordHash: 'hashedpassword',
            roleId: role.id
        });
        userId = user.id;

        token = signTestToken({ id: userId, username: user.username }, process.env.JWT_SECRET);

        post = await Post.create({
            userId,
            content: 'This is a test post for audio generation.'
        });
        postId = post.id;
    }, 30000);

    afterAll(async () => {
        const audioService = require('../../src/modules/communications/audio.service');
        await audioService.deletePostAudio(postId).catch(() => {});
        if (post) await post.destroy({ force: true });
        if (user) await user.destroy({ force: true });
    });

    it('should require a session to generate audio', async () => {
        await request(app)
            .get(`/api/v1/audio/post/${postId}`)
            .expect(401);
    });

    it('should get available voices', async () => {
        const res = await request(app)
            .get('/api/v1/audio/voices')
            .expect(200);

        expect(res.body.voices).toBeInstanceOf(Array);
        expect(res.body.voices.length).toBeGreaterThan(0);
        expect(res.body.default).toBe('alloy');
    });

    it('rechaza un id que no es UUID', async () => {
        await request(app)
            .get('/api/v1/audio/post/..%2F..%2Fconfig')
            .set('Authorization', `Bearer ${token}`)
            .expect(400);
    });

    it('generar audio es parte de Premium', async () => {
        const res = await request(app)
            .get(`/api/v1/audio/post/${postId}`)
            .set('Authorization', `Bearer ${token}`)
            .expect(403);
        expect(res.body.code).toBe('PREMIUM_REQUIRED');
    });

    it('should generate and stream audio for a post', async () => {
        await user.update({ isPremium: true, premiumExpiresAt: new Date(Date.now() + 86400000) });
        const res = await request(app)
            .get(`/api/v1/audio/post/${postId}`)
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        expect(res.headers['content-type']).toBe('audio/mpeg');
        expect(res.headers['cache-control']).toContain('private');
    }, 15000);

    it('escuchar un audio ya generado no pide Premium', async () => {
        await user.update({ isPremium: false, premiumExpiresAt: null });
        const res = await request(app)
            .get(`/api/v1/audio/post/${postId}`)
            .set('Authorization', `Bearer ${token}`)
            .expect(200);
        expect(res.headers['content-type']).toBe('audio/mpeg');
    });

    it('should reject invalid voice', async () => {
        const res = await request(app)
            .get(`/api/v1/audio/post/${postId}?voice=invalid`)
            .set('Authorization', `Bearer ${token}`)
            .expect(400);

        expect(res.body.error).toBe('Invalid voice');
    });
});

