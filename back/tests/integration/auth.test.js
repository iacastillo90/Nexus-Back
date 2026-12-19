const request = require('supertest');
const app = require('../../src/app');
const { User, RefreshToken } = require('../../src/models');
const tokenService = require('../../src/modules/auth/token.service');
const { TERMS_VERSION } = require('../../src/modules/legal/legal.version');

jest.mock('../../src/modules/auth/mailer.service', () => ({
    sendVerificationEmail: jest.fn().mockResolvedValue(true),
    sendPasswordRecoveryEmail: jest.fn().mockResolvedValue(true),
}));
const mailer = require('../../src/modules/auth/mailer.service');

const unique = Date.now();
const alice = { email: `alice_${unique}@example.com`, username: `alice_${unique}`, password: 'Correct-horse-1', acceptTerms: true };
const bob = { email: `bob_${unique}@example.com`, username: `bob_${unique}`, password: 'Battery-staple-2', acceptTerms: true };

describe('Auth and user security', () => {
    let aliceSession;
    let bobSession;

    afterAll(async () => {
        const users = await User.unscoped().findAll({
            where: { username: [alice.username, bob.username] },
            paranoid: false,
        });
        for (const u of users) {
            await RefreshToken.destroy({ where: { userId: u.id } });
            await u.destroy({ force: true });
        }
    });

    describe('register and login', () => {
        it('registers, returns tokens and never the password hash', async () => {
            const res = await request(app).post('/api/v1/auth/register').send(alice).expect(201);
            expect(res.body.token).toEqual(expect.any(String));
            expect(res.body.refreshToken).toEqual(expect.any(String));
            expect(res.body.user.email).toBe(alice.email);
            expect(res.body.user.passwordHash).toBeUndefined();
            expect(mailer.sendVerificationEmail).toHaveBeenCalledWith(alice.email, expect.any(String));
            aliceSession = res.body;

            const resBob = await request(app).post('/api/v1/auth/register').send(bob).expect(201);
            bobSession = resBob.body;
        });

        it('drops fields that are not part of the registration form', async () => {
            const res = await request(app)
                .post('/api/v1/auth/register')
                .send({ ...alice, email: `x_${unique}@example.com`, username: `x_${unique}`, isPremium: true, roleId: 'admin' })
                .expect(201);
            const stored = await User.findByPk(res.body.user.id);
            expect(stored.isPremium).toBe(false);
            await stored.destroy({ force: true });
        });

        it('requires accepting the terms and keeps the proof', async () => {
            const noTerms = { email: `nt_${unique}@example.com`, username: `nt_${unique}`, password: 'Correct-horse-9' };
            const refused = await request(app).post('/api/v1/auth/register').send(noTerms).expect(400);
            expect(JSON.stringify(refused.body)).toMatch(/términos/);
            await request(app).post('/api/v1/auth/register').send({ ...noTerms, acceptTerms: 'yes' }).expect(400);

            const stored = await User.findByPk(aliceSession.user.id);
            expect(stored.termsVersion).toBe(TERMS_VERSION);
            expect(stored.termsAcceptedAt).toBeInstanceOf(Date);
            expect(aliceSession.user.termsAccepted).toBe(true);
        });

        it('asks again when the terms change and records the new acceptance', async () => {
            const auth = { Authorization: `Bearer ${aliceSession.token}` };
            await User.update({ termsVersion: '2000-01-01' }, { where: { id: aliceSession.user.id } });
            const before = await request(app).get('/api/v1/auth/me').set(auth).expect(200);
            expect(before.body.termsAccepted).toBe(false);

            await request(app).post('/api/v1/auth/accept-terms').set(auth).send({ version: '2000-01-01' }).expect(400);
            await request(app).post('/api/v1/auth/accept-terms').send({ version: TERMS_VERSION }).expect(401);
            const after = await request(app).post('/api/v1/auth/accept-terms').set(auth).send({ version: TERMS_VERSION }).expect(200);
            expect(after.body.termsAccepted).toBe(true);
            expect((await User.findByPk(aliceSession.user.id)).termsVersion).toBe(TERMS_VERSION);
        });

        it('rejects a short password', async () => {
            await request(app)
                .post('/api/v1/auth/register')
                .send({ email: `short_${unique}@example.com`, username: `short_${unique}`, password: '123' })
                .expect(400);
        });

        it('answers the same for a wrong password and an unknown email', async () => {
            const wrong = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: 'nope-nope-nope' });
            const unknown = await request(app).post('/api/v1/auth/login').send({ email: `ghost_${unique}@example.com`, password: 'whatever-123' });
            expect(wrong.status).toBe(401);
            expect(unknown.status).toBe(401);
            expect(wrong.body.message).toBe(unknown.body.message);
        });

        it('logs in with the right password', async () => {
            const res = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            expect(res.body.token).toEqual(expect.any(String));
            expect(res.body.user.passwordHash).toBeUndefined();
        });

        it('blocks deactivated accounts', async () => {
            await User.update({ isActive: false }, { where: { id: bobSession.user.id } });
            await request(app).post('/api/v1/auth/login').send({ email: bob.email, password: bob.password }).expect(403);
            await User.update({ isActive: true }, { where: { id: bobSession.user.id } });
        });
    });

    describe('tokens', () => {
        it('returns the current user on /auth/me', async () => {
            const res = await request(app).get('/api/v1/auth/me').set('Authorization', `Bearer ${aliceSession.token}`).expect(200);
            expect(res.body.id).toBe(aliceSession.user.id);
            expect(res.body.email).toBe(alice.email);
        });

        it('does not accept a password recovery token as a login token', async () => {
            const user = await User.unscoped().findByPk(aliceSession.user.id);
            const recovery = tokenService.signPurposeToken('recovery', user, '15m');
            await request(app).get('/api/v1/auth/me').set('Authorization', `Bearer ${recovery}`).expect(401);
        });

        it('rotates the refresh token and detects reuse', async () => {
            const first = await request(app).post('/api/v1/auth/refresh').send({ refreshToken: aliceSession.refreshToken }).expect(200);
            expect(first.body.refreshToken).not.toBe(aliceSession.refreshToken);

            // Reusing the old token revokes the whole session, including the new one
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: aliceSession.refreshToken }).expect(401);
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: first.body.refreshToken }).expect(401);
        });

        it('closes the session on logout', async () => {
            const login = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            await request(app).post('/api/v1/auth/logout').send({ refreshToken: login.body.refreshToken }).expect(200);
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: login.body.refreshToken }).expect(401);
        });
    });

    describe('password reset', () => {
        it('changes the password once and closes every session', async () => {
            const login = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            const user = await User.unscoped().findByPk(aliceSession.user.id);
            const token = tokenService.signPurposeToken('recovery', user, '15m');

            await request(app).post('/api/v1/auth/reset-password').send({ token, newPassword: 'New-password-123' }).expect(200);
            // Same link a second time does not work
            await request(app).post('/api/v1/auth/reset-password').send({ token, newPassword: 'Other-password-456' }).expect(401);
            // Old sessions are closed
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: login.body.refreshToken }).expect(401);

            await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: 'New-password-123' }).expect(200);
            alice.password = 'New-password-123';
        });

        it('answers the same whether or not the email exists', async () => {
            const known = await request(app).post('/api/v1/auth/recover-password').send({ email: alice.email }).expect(200);
            const unknown = await request(app).post('/api/v1/auth/recover-password').send({ email: `ghost_${unique}@example.com` }).expect(200);
            expect(known.body.message).toBe(unknown.body.message);
        });

        it('verifies the email with its link', async () => {
            const user = await User.findByPk(aliceSession.user.id);
            const token = tokenService.signPurposeToken('verification', user, '24h');
            await request(app).post('/api/v1/auth/verify-email').send({ token }).expect(200);
            await user.reload();
            expect(user.isVerified).toBe(true);
        });
    });

    describe('change password', () => {
        it('asks for the current password and closes the other sessions', async () => {
            const other = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            const here = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            const auth = { Authorization: `Bearer ${here.body.token}` };

            await request(app).post('/api/v1/auth/change-password').set(auth)
                .send({ currentPassword: 'not-my-password', newPassword: 'Changed-pass-789' }).expect(400);
            await request(app).post('/api/v1/auth/change-password').set(auth)
                .send({ currentPassword: alice.password, newPassword: 'short' }).expect(400);
            await request(app).post('/api/v1/auth/change-password').set(auth)
                .send({ currentPassword: alice.password, newPassword: 'Changed-pass-789' }).expect(200);

            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: other.body.refreshToken }).expect(401);
            await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: 'Changed-pass-789' }).expect(200);
            alice.password = 'Changed-pass-789';
        });

        it('closes every session on request', async () => {
            const login = await request(app).post('/api/v1/auth/login').send({ email: alice.email, password: alice.password }).expect(200);
            await request(app).post('/api/v1/auth/logout-all').set('Authorization', `Bearer ${login.body.token}`).expect(200);
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: login.body.refreshToken }).expect(401);
        });
    });

    describe('user profile permissions', () => {
        it('hides private fields from other users', async () => {
            const res = await request(app)
                .get(`/api/v1/users/${aliceSession.user.id}`)
                .set('Authorization', `Bearer ${bobSession.token}`)
                .expect(200);
            expect(res.body.username).toBe(alice.username);
            expect(res.body.email).toBeUndefined();
        });

        it('ignores fields the user cannot change', async () => {
            const res = await request(app)
                .put(`/api/v1/users/${bobSession.user.id}`)
                .set('Authorization', `Bearer ${bobSession.token}`)
                .send({ firstName: 'Bob', isPremium: true, karmaPoints: 9999, isVerified: true })
                .expect(200);
            expect(res.body.firstName).toBe('Bob');
            const stored = await User.findByPk(bobSession.user.id);
            expect(stored.isPremium).toBe(false);
            expect(stored.karmaPoints).toBe(0);
        });

        it('pide la contraseña actual para cambiar el correo', async () => {
            const url = `/api/v1/users/${bobSession.user.id}`;
            const auth = { Authorization: `Bearer ${bobSession.token}` };
            const newEmail = `bob_new_${unique}@example.com`;
            await request(app).put(url).set(auth).send({ email: newEmail }).expect(400);
            await request(app).put(url).set(auth).send({ email: newEmail, currentPassword: 'wrong-pass-1' }).expect(400);
            expect((await User.findByPk(bobSession.user.id)).email).toBe(bob.email);
            // Solo la contraseña, sin otro cambio, no es una actualización.
            await request(app).put(url).set(auth).send({ currentPassword: bob.password }).expect(400);

            await request(app).put(url).set(auth).send({ email: newEmail, currentPassword: bob.password }).expect(200);
            const stored = await User.findByPk(bobSession.user.id);
            expect(stored.email).toBe(newEmail);
            expect(stored.isVerified).toBe(false);
            await stored.update({ email: bob.email });
        });

        it('does not let a user delete someone else', async () => {
            await request(app)
                .delete(`/api/v1/users/${aliceSession.user.id}`)
                .set('Authorization', `Bearer ${bobSession.token}`)
                .expect(403);
            expect(await User.findByPk(aliceSession.user.id)).not.toBeNull();
        });

        it('lets a user delete their own account and closes their sessions', async () => {
            const { Post } = require('../../src/models');
            await Post.create({ userId: bobSession.user.id, content: 'Se borra con la cuenta' });
            const login = await request(app).post('/api/v1/auth/login').send({ email: bob.email, password: bob.password }).expect(200);
            await request(app)
                .delete(`/api/v1/users/${bobSession.user.id}`)
                .set('Authorization', `Bearer ${login.body.token}`)
                .expect(200);
            await request(app).post('/api/v1/auth/refresh').send({ refreshToken: login.body.refreshToken }).expect(401);
            // El token de acceso deja de valer al instante, aunque no haya vencido.
            await request(app).get('/api/v1/users/me/profile').set('Authorization', `Bearer ${login.body.token}`).expect(401);
            // Se borra de verdad, con sus publicaciones, y el correo queda libre.
            expect(await User.unscoped().findByPk(bobSession.user.id, { paranoid: false })).toBeNull();
            expect(await Post.count({ where: { userId: bobSession.user.id }, paranoid: false })).toBe(0);
            await request(app).post('/api/v1/auth/register').send(bob).expect(201);
        });
    });
});
