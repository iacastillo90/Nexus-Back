const request = require('supertest');

const load = (env) => {
    jest.resetModules();
    Object.assign(process.env, env);
    return require('../../src/app');
};

describe('Enlaces compartidos', () => {
    const saved = { ...process.env };
    afterEach(() => {
        process.env = { ...saved };
    });

    it('sin configuración no publica los archivos de enlaces de la app', async () => {
        const app = load({ ANDROID_CERT_SHA256: '', APPLE_TEAM_ID: '' });
        await request(app).get('/.well-known/assetlinks.json').expect(404);
        await request(app).get('/.well-known/apple-app-site-association').expect(404);
    });

    it('arma assetlinks y apple-app-site-association con la configuración', async () => {
        const app = load({
            ANDROID_CERT_SHA256: 'AA:BB, CC:DD',
            APPLE_TEAM_ID: 'TEAM123',
            MOBILE_APP_ID: 'com.nexus.app',
        });
        const android = await request(app).get('/.well-known/assetlinks.json').expect(200);
        expect(android.body[0].target).toEqual({
            namespace: 'android_app',
            package_name: 'com.nexus.app',
            sha256_cert_fingerprints: ['AA:BB', 'CC:DD'],
        });
        const ios = await request(app).get('/.well-known/apple-app-site-association').expect(200);
        expect(ios.headers['content-type']).toMatch(/application\/json/);
        expect(ios.body.applinks.details[0].appIDs).toEqual(['TEAM123.com.nexus.app']);
    });

    it('la página de una publicación invita a abrir la app sin mostrar el contenido', async () => {
        const app = load({ IOS_STORE_URL: 'https://apps.apple.com/app/id1', ANDROID_STORE_URL: '' });
        const res = await request(app).get('/post/3f2c1a52-8d7e-4a51-9a1e-1c2b3d4e5f60').expect(200);
        expect(res.text).toContain('Una publicación en Nexus');
        expect(res.text).toContain('https://apps.apple.com/app/id1');
        expect(res.headers['x-robots-tag']).toBe('noindex');
        await request(app).get('/u/no-es-un-id').expect(404);
    });
});
