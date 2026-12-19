const request = require('supertest');
const { User, Dream, DreamContribution } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

// Mock AIFactory
jest.mock('../../src/services/ai/ai.factory', () => ({
    getProvider: jest.fn().mockReturnValue({
        generateText: jest.fn().mockResolvedValue('AI generated dream narrative segment...'),
        generateEmbedding: jest.fn().mockResolvedValue([])
    })
}));

// Mock Socket.IO
jest.mock('../../src/config/socket', () => ({
    getIO: jest.fn().mockReturnValue({
        to: jest.fn().mockReturnThis(),
        emit: jest.fn()
    })
}));

const app = require('../../src/app');

const generateToken = (user) => {
    return signTestToken(
        { id: user.id, username: user.username, role: user.role },
        process.env.JWT_SECRET || 'default_secret_do_not_use_in_prod',
        { expiresIn: '1h' }
    );
};

describe('Collective Dreaming Integration', () => {
    let authToken;
    let user;
    let dreamId;

    beforeAll(async () => {
        // Create test user
        const uniqueId = Date.now();
        user = await User.create({
            username: `dreamer_${uniqueId}`,
            email: `dreamer_${uniqueId}@example.com`,
            passwordHash: 'hashedpassword',
            isActive: true,
            isVerified: true
        });

        authToken = generateToken(user);
    });

    afterAll(async () => {
        if (user) {
            await Dream.destroy({ where: { createdBy: user.id } });
            await User.destroy({ where: { id: user.id } });
        }
    });

    describe('Dream Flow', () => {
        it('creates a dream with the fields the app shows', async () => {
            const res = await request(app)
                .post('/api/v1/dreams')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ title: 'Test Dream', description: 'Una ciudad que flota sobre el mar', maxContributions: 2, tags: ['Mar', 'mar', 'ciudad'] })
                .expect(201);

            dreamId = res.body.data.id;
            expect(res.body.data).toMatchObject({
                title: 'Test Dream',
                description: 'Una ciudad que flota sobre el mar',
                creatorId: user.id,
                creatorName: user.username,
                maxContributions: 2,
                currentContributions: 0,
                status: 'active',
                tags: ['mar', 'ciudad'],
                likeCount: 0,
                isLiked: false,
            });
        });

        it('rejects a dream without a description', async () => {
            await request(app)
                .post('/api/v1/dreams')
                .set('Authorization', `Bearer ${authToken}`)
                .send({ title: 'Solo título' })
                .expect(400);
        });

        it('adds numbered contributions, evolves the story and closes when full', async () => {
            const first = await request(app)
                .post(`/api/v1/dreams/${dreamId}/contributions`)
                .set('Authorization', `Bearer ${authToken}`)
                .send({ content: 'A flying fish appears.' })
                .expect(201);
            expect(first.body.data).toMatchObject({ dreamId, userId: user.id, order: 1, content: 'A flying fish appears.' });

            await request(app)
                .post(`/api/v1/dreams/${dreamId}/contributions`)
                .set('Authorization', `Bearer ${authToken}`)
                .send({ content: 'The sea turns into glass.' })
                .expect(201);

            await request(app)
                .post(`/api/v1/dreams/${dreamId}/contributions`)
                .set('Authorization', `Bearer ${authToken}`)
                .send({ content: 'One too many.' })
                .expect(400);

            const list = await request(app)
                .get(`/api/v1/dreams/${dreamId}/contributions`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(list.body.data.map((c) => c.order)).toEqual([1, 2]);

            await new Promise((r) => setTimeout(r, 50));
            const dream = await request(app)
                .get(`/api/v1/dreams/${dreamId}`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(dream.body.data).toMatchObject({ status: 'completed', currentContributions: 2, viewCount: 0 });
            expect(dream.body.data.completedAt).toBeTruthy();
            expect(dream.body.data.narrative).toBe('AI generated dream narrative segment...');
        });

        it('lists dreams by status', async () => {
            const done = await request(app)
                .get('/api/v1/dreams?status=completed')
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(done.body.data.map((d) => d.id)).toContain(dreamId);

            const active = await request(app)
                .get('/api/v1/dreams?status=active')
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(active.body.data.map((d) => d.id)).not.toContain(dreamId);
        });

        it('toggles likes on dreams and contributions', async () => {
            const like = await request(app)
                .post(`/api/v1/dreams/${dreamId}/like`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(like.body.data).toEqual({ liked: true, likeCount: 1 });
            const unlike = await request(app)
                .post(`/api/v1/dreams/${dreamId}/like`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(unlike.body.data).toEqual({ liked: false, likeCount: 0 });

            const contributions = await DreamContribution.findAll({ where: { dreamId } });
            const res = await request(app)
                .post(`/api/v1/dreams/contributions/${contributions[0].id}/like`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(res.body.data).toEqual({ liked: true, likeCount: 1 });

            const list = await request(app)
                .get(`/api/v1/dreams/${dreamId}/contributions`)
                .set('Authorization', `Bearer ${authToken}`)
                .expect(200);
            expect(list.body.data.find((c) => c.id === contributions[0].id)).toMatchObject({ likeCount: 1, isLiked: true });
        });

        it('returns 404 for an unknown dream', async () => {
            await request(app)
                .get('/api/v1/dreams/00000000-0000-4000-8000-000000000000')
                .set('Authorization', `Bearer ${authToken}`)
                .expect(404);
        });
    });
});

