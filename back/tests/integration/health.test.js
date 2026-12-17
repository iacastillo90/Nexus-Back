const request = require('supertest');
const app = require('../../src/app');

describe('GET /api/v1/health', () => {
    it('informa que la base de datos y Redis responden', async () => {
        const res = await request(app).get('/api/v1/health').expect(200);
        expect(res.body).toEqual({ status: 'ok', database: 'ok', redis: 'ok' });
        expect(res.headers['cache-control']).toBe('no-store');
    });
});
