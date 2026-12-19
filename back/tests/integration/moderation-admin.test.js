const request = require('supertest');
const app = require('../../src/app');
const { User, Post, Report } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

describe('Panel de moderación', () => {
    const users = {};
    const api = (method, path, who) =>
        request(app)[method](`/api/v1${path}`).set({ Authorization: `Bearer ${users[who].token}` });

    beforeAll(async () => {
        const tag = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        for (const name of ['mod', 'gil', 'hugo', 'ines']) {
            const u = await User.create({ username: `${name}m_${tag}`, email: `${name}m_${tag}@example.com`, passwordHash: 'x' });
            users[name] = {
                id: u.id,
                token: signTestToken({ id: u.id, username: u.username, role: name === 'mod' ? 'admin' : 'user' }),
            };
        }
    });

    afterAll(async () => {
        const ids = Object.values(users).map((u) => u.id);
        await Report.destroy({ where: { reporterId: ids } });
        await User.destroy({ where: { id: ids }, force: true });
    });

    const postBy = async (who, content) =>
        (await api('post', '/posts', who).send({ content }).expect(201)).body.data.id;

    it('is only for admins', async () => {
        await api('get', '/reports', 'gil').expect(403);
        await api('patch', '/reports/00000000-0000-4000-8000-000000000000', 'gil').send({ action: 'dismiss' }).expect(403);
        await api('post', `/reports/users/${users.hugo.id}/reactivate`, 'gil').expect(403);
    });

    it('lets moderators use the panel too', async () => {
        const token = signTestToken({ id: users.gil.id, username: 'gil', role: 'moderator' });
        await request(app).get('/api/v1/reports').set({ Authorization: `Bearer ${token}` }).expect(200);
    });

    it('lists pending reports with their context and dismisses one', async () => {
        const postId = await postBy('hugo', 'Una publicación dudosa');
        const r1 = await api('post', '/reports', 'gil').send({ postId, reason: 'spam', details: 'Repite enlaces' }).expect(201);
        await api('post', '/reports', 'ines').send({ postId, reason: 'spam' }).expect(201);

        const list = await api('get', '/reports?limit=100', 'mod').expect(200);
        const item = list.body.data.find((r) => r.id === r1.body.data.id);
        expect(item).toMatchObject({
            status: 'pending',
            reason: 'spam',
            details: 'Repite enlaces',
            reporter: { id: users.gil.id },
            user: { id: users.hugo.id, isActive: true },
            post: { id: postId, content: 'Una publicación dudosa' },
            pendingReports: 2,
        });

        await api('patch', `/reports/${r1.body.data.id}`, 'mod').send({ action: 'dismiss' }).expect(200);
        expect((await Report.findByPk(r1.body.data.id)).status).toBe('reviewed');
        const reviewed = await api('get', '/reports?status=reviewed&limit=100', 'mod').expect(200);
        expect(reviewed.body.data.map((r) => r.id)).toContain(r1.body.data.id);
        await api('patch', `/reports/${r1.body.data.id}`, 'mod').send({ action: 'nada' }).expect(400);
    });

    it('removes a reported post', async () => {
        const postId = await postBy('hugo', 'Esta se borra');
        const r = await api('post', '/reports', 'gil').send({ postId, reason: 'hate' }).expect(201);
        await api('patch', `/reports/${r.body.data.id}`, 'mod').send({ action: 'remove_post' }).expect(200);
        expect(await Post.findByPk(postId)).toBeNull();
        await api('get', `/posts/${postId}`, 'gil').expect(404);
    });

    it('suspends an account, hides its posts and can reactivate it', async () => {
        const postId = await postBy('ines', 'Publicación de una cuenta que se suspende');
        const r = await api('post', '/reports', 'gil').send({ userId: users.ines.id, reason: 'harassment' }).expect(201);
        await api('patch', `/reports/${r.body.data.id}`, 'mod').send({ action: 'suspend_user' }).expect(200);

        expect((await User.findByPk(users.ines.id)).isActive).toBe(false);
        expect((await Report.findByPk(r.body.data.id)).status).toBe('resolved');
        await api('get', `/posts/${postId}`, 'gil').expect(404);
        const feed = await api('get', '/posts/feed?limit=50', 'gil').expect(200);
        expect(feed.body.data.map((p) => p.id)).not.toContain(postId);
        // Su sesión se corta al instante, aunque el token no haya vencido.
        const cut = await api('get', `/posts/${postId}`, 'ines').expect(401);
        expect(cut.body.error).toMatch(/revoked/);

        await api('post', `/reports/users/${users.ines.id}/reactivate`, 'mod').expect(200);
        expect((await User.findByPk(users.ines.id)).isActive).toBe(true);
        await api('get', `/posts/${postId}`, 'gil').expect(200);
        await api('get', `/posts/${postId}`, 'ines').expect(200);
    });

    it('does not let an admin suspend their own account', async () => {
        const r = await api('post', '/reports', 'gil').send({ userId: users.mod.id, reason: 'other' }).expect(201);
        await api('patch', `/reports/${r.body.data.id}`, 'mod').send({ action: 'suspend_user' }).expect(400);
    });
});
