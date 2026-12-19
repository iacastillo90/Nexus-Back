const request = require('supertest');

const load = (env) => {
    jest.resetModules();
    Object.assign(process.env, env);
    return require('../../src/app');
};

describe('Páginas legales', () => {
    const saved = { ...process.env };
    afterEach(() => {
        process.env = { ...saved };
    });

    it('publica términos, privacidad y borrado de cuenta sin sesión', async () => {
        const app = load({ SUPPORT_EMAIL: 'soporte@example.com', LEGAL_NAME: 'Nexus SpA', LEGAL_REVIEWED: 'false' });
        for (const path of ['/legal/terms', '/legal/privacy', '/legal/community', '/legal/delete-account']) {
            const res = await request(app).get(path).expect(200).expect('Content-Type', /html/);
            expect(res.text).toContain('soporte@example.com');
            expect(res.text).toContain('Versión preliminar');
            expect(res.text).not.toContain('<script');
        }
        const privacy = await request(app).get('/legal/privacy');
        expect(privacy.text).toContain('Nexus SpA');
        expect(privacy.text).toContain('14 días');
        // Lo que exigen la ley chilena y las tiendas.
        expect(privacy.text).toContain('Ley 21.719');
        expect(privacy.text).toContain('dato sensible');
        expect(privacy.text).toContain('30 días corridos');
        const terms = await request(app).get('/legal/terms');
        expect(terms.text).toContain('retracto');
        expect(terms.text).toContain('24 horas');
        expect(terms.text).toContain('SERNAC');
    });

    it('quita el aviso de borrador una vez revisadas y escapa la configuración', async () => {
        const app = load({ LEGAL_REVIEWED: 'true', LEGAL_NAME: '<b>X</b>', SUPPORT_EMAIL: '', LEGAL_TAX_ID: '' });
        const res = await request(app).get('/legal/terms').expect(200);
        expect(res.text).not.toContain('Versión preliminar');
        expect(res.text).toContain('&lt;b&gt;X&lt;/b&gt;');
        expect(res.text).not.toContain('mailto:');
        // Lo que falta se ve, para no publicar con huecos.
        expect(res.text).toContain('[RUT por completar]');
    });
});
