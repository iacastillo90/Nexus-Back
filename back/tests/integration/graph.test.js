const request = require('supertest');
const { signTestToken } = require('../helpers/auth');
const app = require('../../src/app');
const { sequelize } = require('../../src/models');

// Mock Redis
jest.mock('../../src/config/redis', () => {
    const mRedisClient = {
        connect: jest.fn(),
        duplicate: jest.fn().mockReturnThis(),
        get: jest.fn().mockResolvedValue(null),
        setEx: jest.fn(),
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

describe('Graph Integration', () => {
    let token;
    let user1Id, user2Id, user3Id;

    beforeAll(async () => {
        const { User, Role, Post, Comment, Like, Follow } = require('../../src/models');

        // Clean up
        await Follow.destroy({ where: {}, truncate: false, force: true });
        await Like.destroy({ where: {}, truncate: false, force: true });
        await Comment.destroy({ where: {}, truncate: false, force: true });
        await Post.destroy({ where: {}, truncate: false, force: true });
        await User.destroy({ where: {}, truncate: false, force: true });
        await Role.destroy({ where: {}, truncate: false, force: true });

        const [role] = await Role.findOrCreate({
            where: { name: 'user' },
            defaults: { description: 'Standard user' }
        });

        // Create test users
        const [user1] = await User.findOrCreate({
            where: { username: 'graphuser1' },
            defaults: {
                email: 'graph1@example.com',
                passwordHash: 'hashedpassword',
                roleId: role.id
            }
        });
        user1Id = user1.id;

        const [user2] = await User.findOrCreate({
            where: { username: 'graphuser2' },
            defaults: {
                email: 'graph2@example.com',
                passwordHash: 'hashedpassword',
                roleId: role.id
            }
        });
        user2Id = user2.id;

        const [user3] = await User.findOrCreate({
            where: { username: 'graphuser3' },
            defaults: {
                email: 'graph3@example.com',
                passwordHash: 'hashedpassword',
                roleId: role.id
            }
        });
        user3Id = user3.id;

        // Create follow relationships
        await Follow.create({ followerId: user1Id, followingId: user2Id });
        await Follow.create({ followerId: user2Id, followingId: user3Id });
        await Follow.create({ followerId: user3Id, followingId: user1Id });

        token = signTestToken({ id: user1Id, username: 'graphuser1' }, process.env.JWT_SECRET || 'default_secret_do_not_use_in_prod');
    }, 30000);

    afterAll(async () => {
    });

    it('pide sesión', async () => {
        await request(app).get('/api/v1/graph/network').expect(401);
        await request(app).get('/api/v1/graph/influencers').expect(401);
    });

    it('rechaza parámetros fuera del tope', async () => {
        const auth = { Authorization: `Bearer ${token}` };
        await request(app).get('/api/v1/graph/network?limit=100000').set(auth).expect(400);
        await request(app).get(`/api/v1/graph/user/${user1Id}/neighborhood?depth=9`).set(auth).expect(400);
        await request(app).get('/api/v1/graph/user/no-es-un-id/neighborhood').set(auth).expect(400);
        await request(app).get('/api/v1/graph/influencers?limit=5000').set(auth).expect(400);
    });

    it('should get network graph', async () => {
        const res = await request(app)
            .get('/api/v1/graph/network')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        // Los tres follows entre las tres cuentas, y cada una con 1 seguidor.
        expect(res.body.data.edges).toHaveLength(3);
        for (const node of res.body.data.nodes) {
            expect(node.metadata.followers).toBe(1);
            expect(node.metadata.following).toBe(1);
        }

        expect(res.body.data.nodes).toBeInstanceOf(Array);
        expect(res.body.data.edges).toBeInstanceOf(Array);
        expect(res.body.data.metadata).toBeDefined();
        expect(res.body.data.metadata.totalNodes).toBeGreaterThan(0);
    });

    it('should get user neighborhood', async () => {
        const res = await request(app)
            .get(`/api/v1/graph/user/${user1Id}/neighborhood?depth=2`)
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        expect(res.body.data.nodes).toBeInstanceOf(Array);
        expect(res.body.data.edges).toBeInstanceOf(Array);
        expect(res.body.data.metadata.centerNode).toBe(user1Id);
    });

    it('should get influential users', async () => {
        const res = await request(app)
            .get('/api/v1/graph/influencers?limit=5')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        expect(res.body.data).toBeInstanceOf(Array);
        expect(res.body.meta.total).toBeGreaterThan(0);

        // Verify structure
        if (res.body.data.length > 0) {
            expect(res.body.data[0]).toHaveProperty('userId');
            expect(res.body.data[0]).toHaveProperty('influenceScore');
            expect(res.body.data[0]).toHaveProperty('username');
        }
    });
});

