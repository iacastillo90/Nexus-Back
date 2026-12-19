const request = require('supertest');
const app = require('../../src/app');
const { User, Post } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

describe('Visibilidad de publicaciones', () => {
    const users = {};
    const posts = {};
    const api = (method, path, who) =>
        request(app)[method](`/api/v1${path}`).set({ Authorization: `Bearer ${users[who].token}` });

    beforeAll(async () => {
        const tag = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        for (const name of ['ana', 'beto', 'caro']) {
            const u = await User.create({ username: `${name}v_${tag}`, email: `${name}v_${tag}@example.com`, passwordHash: 'x' });
            users[name] = { id: u.id, token: signTestToken({ id: u.id, username: u.username }) };
        }
        // Beto sigue a Ana; Caro no.
        await api('post', `/users/${users.ana.id}/follow`, 'beto').expect(200);
        for (const visibility of ['PUBLIC', 'FOLLOWERS', 'PRIVATE']) {
            const res = await api('post', '/posts', 'ana')
                .send({ content: `Visible ${visibility} ${tag}`, visibility })
                .expect(201);
            expect(res.body.data.visibility).toBe(visibility);
            posts[visibility] = res.body.data.id;
        }
    });

    afterAll(async () => {
        await User.destroy({ where: { id: Object.values(users).map((u) => u.id) }, force: true });
    });

    const seenIn = async (path, who) => {
        const res = await api('get', path, who).expect(200);
        return new Set(res.body.data.map((p) => p.id));
    };

    it('defaults to PUBLIC and rejects unknown values', async () => {
        const res = await api('post', '/posts', 'caro').send({ content: 'Sin elegir' }).expect(201);
        expect(res.body.data.visibility).toBe('PUBLIC');
        await api('post', '/posts', 'caro').send({ content: 'Mal', visibility: 'SECRET' }).expect(400);
    });

    it('shows each post only to who can see it', async () => {
        const expectations = {
            ana: ['PUBLIC', 'FOLLOWERS', 'PRIVATE'],
            beto: ['PUBLIC', 'FOLLOWERS'],
            caro: ['PUBLIC'],
        };
        for (const [who, visible] of Object.entries(expectations)) {
            for (const [visibility, id] of Object.entries(posts)) {
                await api('get', `/posts/${id}`, who).expect(visible.includes(visibility) ? 200 : 404);
            }
            const feed = await seenIn('/posts/feed?limit=50', who);
            const profile = await seenIn(`/users/${users.ana.id}/posts?limit=50`, who);
            for (const [visibility, id] of Object.entries(posts)) {
                expect(feed.has(id)).toBe(visible.includes(visibility));
                expect(profile.has(id)).toBe(visible.includes(visibility));
            }
        }
    });

    it('counts only visible posts on the profile', async () => {
        const forCaro = await api('get', `/users/${users.ana.id}/profile`, 'caro').expect(200);
        const forAna = await api('get', `/users/${users.ana.id}/profile`, 'ana').expect(200);
        expect(forCaro.body.data.postsCount).toBe(1);
        expect(forAna.body.data.postsCount).toBe(3);
    });

    it('blocks interactions with posts the viewer cannot see', async () => {
        await api('post', `/posts/${posts.PRIVATE}/like`, 'beto').expect(404);
        await api('post', `/posts/${posts.FOLLOWERS}/like`, 'caro').expect(404);
        await api('post', `/posts/${posts.FOLLOWERS}/like`, 'beto').expect(200);
        await api('get', `/posts/${posts.FOLLOWERS}/comments`, 'caro').expect(404);
        await api('post', `/posts/${posts.FOLLOWERS}/comments`, 'caro').send({ content: 'Hola' }).expect(404);
        await api('post', `/posts/${posts.PRIVATE}/bookmark`, 'caro').expect(404);
        await api('post', '/reports', 'caro').send({ postId: posts.PRIVATE, reason: 'spam' }).expect(404);
    });

    it('stops showing followers-only posts after an unfollow', async () => {
        await api('delete', `/users/${users.ana.id}/follow`, 'beto').expect(200);
        await api('get', `/posts/${posts.FOLLOWERS}`, 'beto').expect(404);
        await api('post', `/users/${users.ana.id}/follow`, 'beto').expect(200);
    });

    it('hides non-public posts from search', async () => {
        const res = await api('get', `/search?q=${encodeURIComponent('Visible')}&type=post&limit=50`, 'caro').expect(200);
        const ids = res.body.data.map((r) => r.id);
        expect(ids).toContain(posts.PUBLIC);
        expect(ids).not.toContain(posts.FOLLOWERS);
        expect(ids).not.toContain(posts.PRIVATE);
    });

    it('stores the chosen visibility', async () => {
        const stored = await Post.findByPk(posts.FOLLOWERS);
        expect(stored.visibility).toBe('FOLLOWERS');
    });
});
