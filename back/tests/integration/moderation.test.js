const request = require('supertest');
const app = require('../../src/app');
const { User, Report, Follow } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

describe('Bloquear y reportar', () => {
    const users = {};
    const api = (method, path, who) =>
        request(app)[method](`/api/v1${path}`).set({ Authorization: `Bearer ${users[who].token}` });
    let postId;

    beforeAll(async () => {
        const tag = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        for (const name of ['dani', 'eli', 'fer']) {
            const u = await User.create({ username: `${name}_${tag}`, email: `${name}_${tag}@example.com`, passwordHash: 'x' });
            users[name] = { id: u.id, token: signTestToken({ id: u.id, username: u.username }) };
        }
        const res = await api('post', '/posts', 'eli').send({ content: 'Publicación de Eli' }).expect(201);
        postId = res.body.data.id;
    });

    afterAll(async () => {
        const ids = Object.values(users).map((u) => u.id);
        await Report.destroy({ where: { reporterId: ids } });
        await User.destroy({ where: { id: ids }, force: true });
    });

    it('reports a post once while it is pending', async () => {
        const first = await api('post', '/reports', 'dani').send({ postId, reason: 'spam', details: 'Publicidad' }).expect(201);
        expect(first.body.data).toMatchObject({ status: 'pending', created: true });
        const again = await api('post', '/reports', 'dani').send({ postId, reason: 'spam' }).expect(200);
        expect(again.body.data).toMatchObject({ id: first.body.data.id, created: false });

        const stored = await Report.findByPk(first.body.data.id);
        expect(stored).toMatchObject({ reporterId: users.dani.id, reportedPostId: postId, reportedUserId: users.eli.id });
        expect(stored.reason).toBe('spam: Publicidad');
    });

    it('reports an account and validates the request', async () => {
        await api('post', '/reports', 'dani').send({ userId: users.fer.id, reason: 'harassment' }).expect(201);
        await api('post', '/reports', 'dani').send({ userId: users.dani.id, reason: 'spam' }).expect(400);
        await api('post', '/reports', 'dani').send({ postId, reason: 'no-existe' }).expect(400);
        await api('post', '/reports', 'dani').send({ reason: 'spam' }).expect(400);
        await api('post', '/reports', 'dani').send({ postId, userId: users.fer.id, reason: 'spam' }).expect(400);
        await api('post', '/reports', 'dani').send({ postId: '00000000-0000-4000-8000-000000000000', reason: 'spam' }).expect(404);
    });

    it('blocking hides content both ways and ends follows', async () => {
        await api('post', `/users/${users.eli.id}/follow`, 'dani').expect(200);
        await api('post', `/users/${users.dani.id}/follow`, 'eli').expect(200);

        await api('post', `/users/${users.eli.id}/block`, 'dani').expect(200);
        await api('post', `/users/${users.eli.id}/block`, 'dani').expect(200); // idempotente
        expect(await Follow.count({ where: { followerId: [users.dani.id, users.eli.id], followingId: [users.dani.id, users.eli.id] } })).toBe(0);

        // Quien bloquea deja de ver las publicaciones…
        await api('get', `/posts/${postId}`, 'dani').expect(404);
        const feed = await api('get', '/posts/feed?limit=50', 'dani').expect(200);
        expect(feed.body.data.map((p) => p.id)).not.toContain(postId);
        await api('get', `/users/${users.eli.id}/posts`, 'dani').expect(404);
        // …y la cuenta bloqueada no puede interactuar.
        await api('post', `/users/${users.dani.id}/follow`, 'eli').expect(403);

        const list = await api('get', '/users/me/blocks', 'dani').expect(200);
        expect(list.body.data.map((u) => u.id)).toEqual([users.eli.id]);

        // Otros siguen viéndola.
        await api('get', `/posts/${postId}`, 'fer').expect(200);
    });

    it('unblocking restores access', async () => {
        await api('delete', `/users/${users.eli.id}/block`, 'dani').expect(200);
        await api('get', `/posts/${postId}`, 'dani').expect(200);
        const list = await api('get', '/users/me/blocks', 'dani').expect(200);
        expect(list.body.data).toEqual([]);
    });

    it('cannot block yourself or an unknown account', async () => {
        await api('post', `/users/${users.dani.id}/block`, 'dani').expect(400);
        await api('post', '/users/00000000-0000-4000-8000-000000000000/block', 'dani').expect(404);
    });
});
