const request = require('supertest');
const { config } = require('../../src/config');
const app = require('../../src/app');
const { User } = require('../../src/models');
const { signTestToken } = require('../helpers/auth');

const SECRET = 'rc-test-secret';
const auth = `Bearer ${SECRET}`;

describe('RevenueCat webhook', () => {
    let user;
    let previousSecret;
    const now = Date.now();

    const send = (event, header = auth) =>
        request(app).post('/api/v1/payments/revenuecat/webhook').set('Authorization', header).send({ event });

    beforeAll(async () => {
        previousSecret = config.payments.revenuecatAuth;
        config.payments.revenuecatAuth = SECRET;
        const id = Date.now();
        user = await User.create({
            username: `payer_${id}`,
            email: `payer_${id}@example.com`,
            passwordHash: 'hashedpassword',
        });
    });

    afterAll(async () => {
        config.payments.revenuecatAuth = previousSecret;
        if (user) await user.destroy({ force: true });
    });

    it('rejects calls without the shared secret', async () => {
        await send({ type: 'INITIAL_PURCHASE', app_user_id: user.id }, 'Bearer wrong').expect(401);
        await send({ type: 'INITIAL_PURCHASE', app_user_id: user.id }, '').expect(401);
        await user.reload();
        expect(user.isPremium).toBe(false);
    });

    it('refuses everything when no secret is configured', async () => {
        config.payments.revenuecatAuth = '';
        await send({ type: 'INITIAL_PURCHASE', app_user_id: user.id }, 'Bearer ').expect(503);
        config.payments.revenuecatAuth = SECRET;
    });

    it('grants access on purchase until the expiration date', async () => {
        const res = await send({
            type: 'INITIAL_PURCHASE',
            app_user_id: user.id,
            entitlement_ids: ['premium'],
            expiration_at_ms: now + 30 * 24 * 3600 * 1000,
            event_timestamp_ms: now,
        }).expect(200);
        expect(res.body.applied).toBe(true);
        await user.reload();
        expect(user.isPremium).toBe(true);
        expect(user.echoPlan).toBe('premium');
    });

    it('keeps access when the user cancels auto-renew', async () => {
        await send({ type: 'CANCELLATION', app_user_id: user.id, event_timestamp_ms: now + 1000 }).expect(200);
        await user.reload();
        expect(user.isPremium).toBe(true);
    });

    it('ignores events older than the last one applied', async () => {
        await send({ type: 'EXPIRATION', app_user_id: user.id, event_timestamp_ms: now - 1000 }).expect(200);
        await user.reload();
        expect(user.isPremium).toBe(true);
    });

    it('removes access on expiration', async () => {
        await send({ type: 'EXPIRATION', app_user_id: user.id, event_timestamp_ms: now + 2000 }).expect(200);
        await user.reload();
        expect(user.isPremium).toBe(false);
        expect(user.echoPlan).toBe('free');
    });

    it('ignores anonymous RevenueCat ids', async () => {
        const res = await send({ type: 'INITIAL_PURCHASE', app_user_id: '$RCAnonymousID:abc', event_timestamp_ms: now + 3000 }).expect(200);
        expect(res.body.applied).toBe(false);
    });

    it('reports the subscription status to its owner', async () => {
        const res = await request(app)
            .get('/api/v1/payments/status')
            .set('Authorization', `Bearer ${signTestToken({ id: user.id, username: user.username })}`)
            .expect(200);
        expect(res.body).toMatchObject({ isPremium: false, plan: 'free' });
    });

    it('no longer accepts client-chosen card payments', async () => {
        await request(app)
            .post('/api/v1/payments/stripe/intent')
            .set('Authorization', `Bearer ${signTestToken({ id: user.id })}`)
            .send({ amount: 1, currency: 'usd' })
            .expect(404);
    });
});
