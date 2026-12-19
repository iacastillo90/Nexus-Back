const request = require('supertest');
const app = require('../../src/app');
const { User, RefreshToken } = require('../../src/models');
const tokenService = require('../../src/modules/auth/token.service');

jest.mock('../../src/modules/auth/mailer.service', () => ({
    sendVerificationEmail: jest.fn().mockResolvedValue(true),
    sendPasswordRecoveryEmail: jest.fn().mockResolvedValue(true),
}));

const unique = Date.now();
const carla = { email: `carla_${unique}@example.com`, username: `carla_${unique}`, password: 'First-password-1', acceptTerms: true };

describe('Email link pages', () => {
    let userId;

    beforeAll(async () => {
        const res = await request(app).post('/api/v1/auth/register').send(carla).expect(201);
        userId = res.body.user.id;
    });

    afterAll(async () => {
        await RefreshToken.destroy({ where: { userId } });
        await User.destroy({ where: { id: userId }, force: true });
    });

    it('shows the reset form and changes the password once', async () => {
        const user = await User.unscoped().findByPk(userId);
        const token = tokenService.signPurposeToken('recovery', user, '15m');

        const form = await request(app).get('/recover-password').query({ token }).expect(200);
        expect(form.headers['content-type']).toMatch(/html/);
        expect(form.headers['cache-control']).toBe('no-store');
        expect(form.text).toContain('name="token"');

        const mismatch = await request(app).post('/recover-password').type('form')
            .send({ token, newPassword: 'Second-password-2', confirm: 'Other-one-3' }).expect(400);
        expect(mismatch.text).toContain('no coinciden');

        await request(app).post('/recover-password').type('form')
            .send({ token, newPassword: 'Second-password-2', confirm: 'Second-password-2' }).expect(200);
        await request(app).post('/api/v1/auth/login')
            .send({ email: carla.email, password: 'Second-password-2' }).expect(200);

        // El mismo enlace no sirve dos veces
        await request(app).post('/recover-password').type('form')
            .send({ token, newPassword: 'Third-password-3', confirm: 'Third-password-3' }).expect(400);
    });

    it('escapes whatever comes in the link', async () => {
        const res = await request(app).get('/recover-password')
            .query({ token: '"><script>alert(1)</script>' }).expect(200);
        expect(res.text).not.toContain('<script>');
    });

    it('rejects a missing token', async () => {
        await request(app).get('/recover-password').expect(400);
        await request(app).get('/verify-email').expect(400);
    });

    it('verifies the email only after the button is pressed', async () => {
        const user = await User.findByPk(userId);
        const token = tokenService.signPurposeToken('verification', user, '24h');

        await request(app).get('/verify-email').query({ token }).expect(200);
        await user.reload();
        expect(user.isVerified).toBe(false);

        await request(app).post('/verify-email').type('form').send({ token }).expect(200);
        await user.reload();
        expect(user.isVerified).toBe(true);
    });
});
