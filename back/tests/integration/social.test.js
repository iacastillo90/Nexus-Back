const request = require('supertest');
const app = require('../../src/app');
const { User, Block } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

describe('Funciones sociales y chat', () => {
    const users = {};
    const auth = (name) => ({ Authorization: `Bearer ${users[name].token}` });
    const api = (method, path, who) => request(app)[method](`/api/v1${path}`).set(auth(who));

    beforeAll(async () => {
        const tag = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        for (const name of ['ana', 'beto', 'caro']) {
            const u = await User.create({ username: `${name}_${tag}`, email: `${name}_${tag}@example.com`, passwordHash: 'x' });
            users[name] = { id: u.id, username: u.username, token: signTestToken({ id: u.id, username: u.username }) };
        }
    });

    afterAll(async () => {
        await User.destroy({ where: { id: Object.values(users).map((u) => u.id) }, force: true });
    });

    let postId;

    describe('publicaciones', () => {
        beforeAll(async () => {
            const res = await api('post', '/posts', 'ana').send({ content: 'Hola desde Nexus' }).expect(201);
            postId = res.body.data.id;
        });

        it('likes are idempotent and counted', async () => {
            await api('post', `/posts/${postId}/like`, 'beto').expect(200);
            const res = await api('post', `/posts/${postId}/like`, 'beto').expect(200);
            expect(res.body.data).toEqual({ liked: true, likesCount: 1 });

            const post = await api('get', `/posts/${postId}`, 'beto').expect(200);
            expect(post.body.data).toMatchObject({ likesCount: 1, isLiked: true, username: users.ana.username });
            const asAuthor = await api('get', `/posts/${postId}`, 'ana').expect(200);
            expect(asAuthor.body.data.isLiked).toBe(false);

            const off = await api('delete', `/posts/${postId}/like`, 'beto').expect(200);
            expect(off.body.data).toEqual({ liked: false, likesCount: 0 });
        });

        it('returns 404 for unknown posts and 400 for bad ids', async () => {
            await api('post', '/posts/00000000-0000-4000-8000-000000000000/like', 'beto').expect(404);
            await api('post', '/posts/no-es-un-id/like', 'beto').expect(400);
        });

        it('bookmarks show up in the saved list', async () => {
            await api('post', `/posts/${postId}/bookmark`, 'caro').expect(200);
            const res = await api('get', '/posts/bookmarks', 'caro').expect(200);
            expect(res.body.data.map((p) => p.id)).toContain(postId);
            expect(res.body.data[0].isBookmarked).toBe(true);
            await api('delete', `/posts/${postId}/bookmark`, 'caro').expect(200);
            const after = await api('get', '/posts/bookmarks', 'caro').expect(200);
            expect(after.body.data.map((p) => p.id)).not.toContain(postId);
        });

        it('feed accepts offset and limit', async () => {
            const res = await api('get', '/posts/feed?offset=0&limit=5', 'beto').expect(200);
            expect(res.body.data.length).toBeLessThanOrEqual(5);
            await api('get', '/posts/feed?limit=500', 'beto').expect(400);
        });
    });

    describe('comentarios', () => {
        let commentId;

        it('adds and lists comments with the author', async () => {
            const res = await api('post', `/posts/${postId}/comments`, 'beto').send({ content: '¡Genial!' }).expect(201);
            commentId = res.body.data.id;
            expect(res.body.data).toMatchObject({ content: '¡Genial!', username: users.beto.username, likesCount: 0 });

            const list = await api('get', `/posts/${postId}/comments`, 'ana').expect(200);
            expect(list.body.data.map((c) => c.id)).toContain(commentId);

            const post = await api('get', `/posts/${postId}`, 'ana').expect(200);
            expect(post.body.data.commentsCount).toBe(1);
        });

        it('rejects empty or long comments', async () => {
            await api('post', `/posts/${postId}/comments`, 'beto').send({ content: '' }).expect(400);
            await api('post', `/posts/${postId}/comments`, 'beto').send({ content: 'x'.repeat(501) }).expect(400);
        });

        it('likes comments', async () => {
            await api('post', `/comments/${commentId}/like`, 'ana').expect(200);
            const res = await api('post', `/comments/${commentId}/like`, 'caro').expect(200);
            expect(res.body.data.likesCount).toBe(2);
            await api('delete', `/comments/${commentId}/like`, 'caro').expect(200);
        });

        it('only the author, the post owner or an admin can delete', async () => {
            await api('delete', `/comments/${commentId}`, 'caro').expect(403);
            await api('delete', `/comments/${commentId}`, 'ana').expect(204);
            await api('delete', `/comments/${commentId}`, 'ana').expect(404);
        });
    });

    describe('seguidores y perfiles', () => {
        it('follows once and not oneself', async () => {
            await api('post', `/users/${users.ana.id}/follow`, 'beto').expect(200);
            await api('post', `/users/${users.ana.id}/follow`, 'beto').expect(200);
            await api('post', `/users/${users.beto.id}/follow`, 'beto').expect(400);

            const followers = await api('get', `/users/${users.ana.id}/followers`, 'caro').expect(200);
            expect(followers.body.data.map((u) => u.id)).toEqual([users.beto.id]);
            expect(followers.body.data[0]).not.toHaveProperty('email');
        });

        it('shows the email only on the own profile', async () => {
            const other = await api('get', `/users/${users.ana.id}/profile`, 'beto').expect(200);
            expect(other.body.data).not.toHaveProperty('email');
            expect(other.body.data).toMatchObject({ followersCount: 1, postsCount: 1, isFollowing: true });
            expect(other.body.data.karma).toEqual(expect.objectContaining({
                totalScore: expect.any(Number), tier: expect.any(String), tierProgress: expect.any(Number),
            }));

            const mine = await api('get', '/users/me/profile', 'ana').expect(200);
            expect(mine.body.data.email).toMatch(/@example.com$/);
            expect(mine.body.data.isFollowing).toBeNull();
        });

        it('updates only allowed profile fields', async () => {
            const res = await api('put', '/users/me/profile', 'ana')
                .send({ bio: 'Hola', website: 'https://nexus.example', isPremium: true }).expect(200);
            expect(res.body.data).toMatchObject({ bio: 'Hola', website: 'https://nexus.example', isPremium: false });
            await api('put', '/users/me/profile', 'ana').send({ website: 'javascript:alert(1)' }).expect(400);
        });

        it('returns karma for a user', async () => {
            const res = await api('get', `/users/${users.ana.id}/karma`, 'beto').expect(200);
            expect(res.body.data).toHaveProperty('privileges');
        });

        it('hides blocked users and blocks interactions', async () => {
            await Block.create({ blockerId: users.ana.id, blockedId: users.caro.id });
            await api('get', `/users/${users.ana.id}/profile`, 'caro').expect(404);
            await api('post', `/users/${users.ana.id}/follow`, 'caro').expect(403);
            await api('post', `/posts/${postId}/like`, 'caro').expect(403);
            await Block.destroy({ where: { blockerId: users.ana.id } });
        });

        it('lists followers and hides blocked accounts', async () => {
            await api('post', `/users/${users.ana.id}/follow`, 'caro').expect(200);
            const both = await api('get', `/users/${users.ana.id}/followers`, 'ana').expect(200);
            expect(both.body.data.map((u) => u.id).sort()).toEqual([users.caro.id, users.beto.id].sort());

            const following = await api('get', `/users/${users.caro.id}/following`, 'beto').expect(200);
            expect(following.body.data.map((u) => u.id)).toEqual([users.ana.id]);

            await Block.create({ blockerId: users.beto.id, blockedId: users.caro.id });
            const asBeto = await api('get', `/users/${users.ana.id}/followers`, 'beto').expect(200);
            expect(asBeto.body.data.map((u) => u.id)).toEqual([users.beto.id]);
            await api('get', `/users/${users.caro.id}/following`, 'beto').expect(404);
            await Block.destroy({ where: { blockerId: users.beto.id } });
            await api('delete', `/users/${users.ana.id}/follow`, 'caro').expect(200);
        });
    });

    describe('notificaciones', () => {
        it('lists, counts and marks as read only own notifications', async () => {
            const list = await api('get', '/notifications', 'ana').expect(200);
            const types = list.body.data.map((n) => n.type);
            expect(types).toEqual(expect.arrayContaining(['like', 'comment', 'follow']));
            expect(list.body.data[0]).toMatchObject({ userId: users.ana.id, isRead: false });
            expect(list.body.data[0].title).toBeTruthy();

            const count = await api('get', '/notifications/unread-count', 'ana').expect(200);
            expect(count.body.count).toBe(list.body.data.length);

            const first = list.body.data[0].id;
            await api('put', `/notifications/${first}/read`, 'beto').expect(404);
            await api('put', `/notifications/${first}/read`, 'ana').expect(200);
            await api('put', '/notifications/read-all', 'ana').expect(200);
            const after = await api('get', '/notifications/unread-count', 'ana').expect(200);
            expect(after.body.data.count).toBe(0);

            await api('delete', `/notifications/${first}`, 'ana').expect(204);
        });
    });

    describe('capas', () => {
        it('creates geo posts and finds them by layer', async () => {
            const created = await api('post', '/posts/geo', 'ana').send({
                content: 'Mural', realityLayer: 'art', latitude: -33.4489, longitude: -70.6693, locationName: 'Santiago',
            }).expect(201);
            expect(created.body.data).toMatchObject({ realityLayer: 'art', latitude: -33.4489, longitude: -70.6693, authorName: users.ana.username });

            const art = await api('get', '/layers/art/posts/nearby?lat=-33.4489&lng=-70.6693&radius=500', 'beto').expect(200);
            expect(art.body.data.map((p) => p.content)).toContain('Mural');
            const tech = await api('get', '/layers/tech/posts/nearby?lat=-33.4489&lng=-70.6693&radius=500', 'beto').expect(200);
            expect(tech.body.data.map((p) => p.content)).not.toContain('Mural');
            await api('get', '/layers/otra/posts/nearby?lat=0&lng=0', 'beto').expect(400);
        });
    });

    describe('chat', () => {
        let conversationId;

        it('opens one conversation per pair', async () => {
            const a = await api('post', '/conversations', 'ana').send({ recipientId: users.beto.id }).expect(201);
            const b = await api('post', '/conversations', 'beto').send({ recipientId: users.ana.id }).expect(201);
            conversationId = a.body.data.id;
            expect(b.body.data.id).toBe(conversationId);
            expect(a.body.data).toMatchObject({ participantId: users.beto.id, participantName: users.beto.username, unreadCount: 0 });
        });

        it('sends messages and tracks unread and read state', async () => {
            await api('post', `/conversations/${conversationId}/messages`, 'ana').send({ content: 'Hola Beto' }).expect(201);
            await api('post', `/conversations/${conversationId}/messages`, 'ana').send({ content: '¿Vienes?' }).expect(201);

            const list = await api('get', '/conversations', 'beto').expect(200);
            const conv = list.body.data.find((c) => c.id === conversationId);
            expect(conv).toMatchObject({ unreadCount: 2, lastMessage: '¿Vienes?' });

            const msgs = await api('get', `/conversations/${conversationId}/messages`, 'beto').expect(200);
            expect(msgs.body.data.map((m) => m.content)).toEqual(['Hola Beto', '¿Vienes?']);
            expect(msgs.body.data[0]).toMatchObject({ senderId: users.ana.id, senderName: users.ana.username });

            await api('post', `/conversations/${conversationId}/read`, 'beto').expect(200);
            const after = await api('get', '/conversations', 'beto').expect(200);
            expect(after.body.data.find((c) => c.id === conversationId).unreadCount).toBe(0);

            const forAna = await api('get', `/conversations/${conversationId}/messages`, 'ana').expect(200);
            expect(forAna.body.data.every((m) => m.isRead)).toBe(true);
        });

        it('keeps other people out', async () => {
            await api('get', `/conversations/${conversationId}/messages`, 'caro').expect(404);
            await api('post', `/conversations/${conversationId}/messages`, 'caro').send({ content: 'hola' }).expect(404);
        });

        it('only the sender deletes a message', async () => {
            const msgs = await api('get', `/conversations/${conversationId}/messages`, 'ana').expect(200);
            const id = msgs.body.data[0].id;
            await api('delete', `/messages/${id}`, 'beto').expect(403);
            await api('delete', `/messages/${id}`, 'ana').expect(204);
        });
    });
});
