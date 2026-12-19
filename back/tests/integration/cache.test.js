const request = require('supertest');
const { signTestToken } = require('../helpers/auth');
const app = require('../../src/app');
const { sequelize } = require('../../src/models');

// Mock Redis
jest.mock('../../src/config/redis', () => {
    const mRedisClient = {
        connect: jest.fn(),
        get: jest.fn(),
        setEx: jest.fn(),
        del: jest.fn(),
        keys: jest.fn(),
        on: jest.fn(),
    };
    return {
        getRedisClient: jest.fn(() => Promise.resolve(mRedisClient)),
    };
});

const { getRedisClient } = require('../../src/config/redis');

describe('Cache Integration', () => {
    let token;
    let userId;
    let mockRedis;

    beforeAll(async () => {
        // Sync DB (alter: true to avoid FK issues with force)

        const { User, Role, Post, Comment, Like } = require('../../src/models');

        // Clean up data (hard delete to avoid unique constraint issues with soft-deleted rows)
        // Order matters due to FK constraints
        await Like.destroy({ where: {}, truncate: false, force: true });
        await Comment.destroy({ where: {}, truncate: false, force: true });
        await Post.destroy({ where: {}, truncate: false, force: true });
        await User.destroy({ where: {}, truncate: false, force: true });
        await Role.destroy({ where: {}, truncate: false, force: true });

        const [role] = await Role.findOrCreate({
            where: { name: 'user' },
            defaults: {
                description: 'Standard user'
            }
        });

        const [user] = await User.findOrCreate({
            where: { username: 'testuser' },
            defaults: {
                email: 'test@example.com',
                passwordHash: 'hashedpassword',
                roleId: role.id
            }
        });
        userId = user.id;

        token = signTestToken({ id: userId, username: 'testuser' }, process.env.JWT_SECRET || 'default_secret_do_not_use_in_prod');

        mockRedis = await getRedisClient();
    }, 30000); // Increase timeout to 30s

    afterAll(async () => {
    });

    beforeEach(() => {
        jest.clearAllMocks();
    });

    it('caches public verification lookups', async () => {
        const hash = 'a'.repeat(64);
        mockRedis.get.mockResolvedValueOnce(null);
        mockRedis.setEx.mockResolvedValue(true);

        await request(app).get(`/api/v1/verify/${hash}`).expect(404);
        expect(mockRedis.get).toHaveBeenCalledWith(`verify:${hash}`);

        const cached = { success: true, isValid: true, metadata: { authorId: userId } };
        mockRedis.get.mockResolvedValueOnce(JSON.stringify(cached));
        const res = await request(app).get(`/api/v1/verify/${hash}`).expect(200);
        expect(res.body).toEqual(cached);
    });

    it('does not cache the feed, because likes and counts are per user', async () => {
        const res = await request(app)
            .get('/api/v1/posts/feed')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        expect(res.body.data).toBeInstanceOf(Array);
        expect(mockRedis.get).not.toHaveBeenCalledWith(expect.stringContaining('feed:'));
    });

    it('invalidates trending posts when creating a post', async () => {
        mockRedis.del.mockResolvedValue(1);
        mockRedis.keys.mockResolvedValue([]);

        await request(app)
            .post('/api/v1/posts')
            .set('Authorization', `Bearer ${token}`)
            .send({ content: 'New Post' })
            .expect(201);

        const calls = [...mockRedis.del.mock.calls, ...mockRedis.keys.mock.calls].flat();
        expect(calls.some((c) => String(c).includes('posts:trending'))).toBe(true);
    });
});
