const request = require('supertest');
const { signTestToken } = require('../helpers/auth');
const app = require('../../src/app');
const { sequelize } = require('../../src/models');

// Mock Redis & OpenAI
jest.mock('../../src/config/redis', () => {
    const mRedisClient = {
        connect: jest.fn(),
        json: { set: jest.fn() },
        ft: {
            search: jest.fn(),
            info: jest.fn(),
            create: jest.fn()
        },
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

const { getRedisClient } = require('../../src/config/redis');
const embeddingService = require('../../src/services/embedding.service');

describe('Search Integration', () => {
    let token;
    let userId;
    let mockRedis;

    beforeAll(async () => {
        const { User, Role, Post, Comment, Like, Follow } = require('../../src/models');

        // Clean up data (hard delete to avoid unique constraint issues with soft-deleted rows)
        // Order matters due to FK constraints
        const { Block } = require('../../src/models');
        await Block.destroy({ where: {}, force: true });
        await Like.destroy({ where: {}, truncate: false, force: true });
        await Comment.destroy({ where: {}, truncate: false, force: true });
        await Post.destroy({ where: {}, truncate: false, force: true });
        await Follow.destroy({ where: {}, truncate: false, force: true });
        await User.destroy({ where: {}, truncate: false, force: true });
        await Role.destroy({ where: {}, truncate: false, force: true });

        const [role] = await Role.findOrCreate({
            where: { name: 'user' },
            defaults: { description: 'Standard user' }
        });

        const [user] = await User.findOrCreate({
            where: { username: 'searchuser' },
            defaults: {
                email: 'search@example.com',
                passwordHash: 'hashedpassword',
                roleId: role.id
            }
        });
        userId = user.id;

        token = signTestToken({ id: userId, username: 'searchuser' }, process.env.JWT_SECRET || 'default_secret_do_not_use_in_prod');
        mockRedis = await getRedisClient();
    }, 30000);

    afterAll(async () => {
    });

    beforeEach(() => {
        jest.clearAllMocks();
    });

    it('should index post on creation', async () => {
        // Mock embedding generation
        embeddingService.generateEmbedding.mockResolvedValue([0.1, 0.2, 0.3]);

        // Mock Redis JSON.SET
        mockRedis.json.set.mockResolvedValue('OK');

        const res = await request(app)
            .post('/api/v1/posts')
            .set('Authorization', `Bearer ${token}`)
            .send({ content: 'Semantic search test post' })
            .expect(201);

        // Verify embedding was generated
        expect(embeddingService.generateEmbedding).toHaveBeenCalledWith('Semantic search test post');

        // Wait for async operation
        await new Promise(resolve => setTimeout(resolve, 100));

        expect(mockRedis.json.set).toHaveBeenCalled();
    });

    it('should return search results', async () => {
        // Mock embedding
        embeddingService.generateEmbedding.mockResolvedValue([0.1, 0.2, 0.3]);

        // Mock Redis FT.SEARCH response
        // We need a real post ID to be returned
        const { Post } = require('../../src/models');
        const post = await Post.create({
            userId,
            content: 'Result post'
        });

        mockRedis.ft.search.mockResolvedValue({
            total: 1,
            documents: [
                { id: `post:${post.id}`, value: { score: 0.1 } }
            ]
        });

        const res = await request(app)
            .get('/api/v1/search?q=test&type=post')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);

        // El resultado semántico va primero; después, las coincidencias de texto.
        expect(res.body.data[0]).toMatchObject({ id: post.id, type: 'post', title: 'Result post', subtitle: '@searchuser' });
        expect(res.body.data.map((r) => r.title)).toContain('Semantic search test post');
        expect(mockRedis.ft.search).toHaveBeenCalled();
    });

    it('still finds posts by text when the semantic index fails', async () => {
        embeddingService.generateEmbedding.mockRejectedValue(new Error('provider down'));
        const res = await request(app)
            .get('/api/v1/search?q=Semantic&type=post')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);
        expect(res.body.data.map((r) => r.title)).toEqual(['Semantic search test post']);
    });

    it('finds people and hides blocked accounts', async () => {
        const { User, Role, Block } = require('../../src/models');
        const role = await Role.findOne({ where: { name: 'user' } });
        const make = (username, extra = {}) => User.create({
            username, email: `${username}@example.com`, passwordHash: 'x', roleId: role.id, ...extra,
        });
        const luna = await make('luna_star', { firstName: 'Luna', lastName: 'Rojas' });
        const blocked = await make('luna_blocked');
        await make('luna_off', { isActive: false });
        await Block.create({ blockerId: userId, blockedId: blocked.id });

        const res = await request(app)
            .get('/api/v1/search?q=luna&type=user')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);
        expect(res.body.data).toEqual([
            { id: luna.id, type: 'user', title: 'Luna Rojas', subtitle: '@luna_star', imageUrl: null,
              metadata: { username: 'luna_star', isVerified: false } },
        ]);
    });

    it('searches tags and lists trending ones', async () => {
        embeddingService.generateEmbedding.mockResolvedValue(null);
        const { Post } = require('../../src/models');
        await Post.create({ userId, content: 'Noche de #arte y #Musica' });
        await Post.create({ userId, content: 'Más #arte en la plaza' });
        await Post.create({ userId, content: 'Sin etiquetas' });

        const tags = await request(app)
            .get('/api/v1/search?q=%23ar')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);
        expect(tags.body.data).toEqual([
            { id: 'tag:arte', type: 'tag', title: '#arte', subtitle: '2 publicaciones', imageUrl: null,
              metadata: { tag: 'arte', count: 2 } },
        ]);

        const trending = await request(app)
            .get('/api/v1/search/trending-tags')
            .set('Authorization', `Bearer ${token}`)
            .expect(200);
        expect(trending.body.data.map((t) => t.title)).toEqual(['#arte', '#musica']);
    });

    it('rejects an empty query', async () => {
        await request(app)
            .get('/api/v1/search?q=%20')
            .set('Authorization', `Bearer ${token}`)
            .expect(400);
    });
});

