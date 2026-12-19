const { RedisStore } = require('../../src/middleware/rateLimit');
const { getRedisClient, closeRedisClient } = require('../../src/config/redis');

describe('RedisStore del límite de peticiones', () => {
    afterAll(async () => {
        await closeRedisClient();
    });

    it('counts hits in Redis with the window as expiry', async () => {
        const store = new RedisStore(`test${Date.now()}`);
        store.init({ windowMs: 60000 });
        const key = '203.0.113.7';

        const first = await store.increment(key);
        const second = await store.increment(key);
        expect(first.totalHits).toBe(1);
        expect(second.totalHits).toBe(2);
        expect(second.resetTime.getTime()).toBeGreaterThan(Date.now());
        expect(second.resetTime.getTime()).toBeLessThanOrEqual(Date.now() + 60000);

        const redis = await getRedisClient();
        const ttl = await redis.pTTL(store.prefix + key);
        expect(ttl).toBeGreaterThan(0);
        expect(ttl).toBeLessThanOrEqual(60000);

        await store.decrement(key);
        expect(Number(await redis.get(store.prefix + key))).toBe(1);
        await store.resetKey(key);
        expect(await redis.get(store.prefix + key)).toBeNull();
    });

    it('shares counts between instances with the same name', async () => {
        const name = `shared${Date.now()}`;
        const a = new RedisStore(name);
        const b = new RedisStore(name);
        a.init({ windowMs: 60000 });
        b.init({ windowMs: 60000 });
        await a.increment('198.51.100.1');
        expect((await b.increment('198.51.100.1')).totalHits).toBe(2);
        await a.resetKey('198.51.100.1');
    });

    it('falls back to memory when Redis does not answer', async () => {
        const store = new RedisStore('down', { getClient: () => new Promise(() => {}), timeoutMs: 50 });
        store.init({ windowMs: 60000 });
        expect((await store.increment('x')).totalHits).toBe(1);
        expect((await store.increment('x')).totalHits).toBe(2);
        await store.resetKey('x');
        expect((await store.increment('x')).totalHits).toBe(1);
        store.fallback.shutdown();
    });
});
