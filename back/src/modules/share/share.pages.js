/**
 * @fileoverview Enlaces que se comparten desde la app.
 *
 * - /.well-known/assetlinks.json y /.well-known/apple-app-site-association
 *   le dicen a Android e iOS que la app abre los enlaces de este dominio.
 *   Se arman con la configuración; sin ella responden 404.
 * - /post/:id y /u/:id: si la app no está instalada, el enlace abre esta
 *   página, que invita a instalarla. No muestra el contenido: las
 *   publicaciones solo se ven con sesión iniciada.
 * @module modules/share/share.pages
 */
const express = require('express');
const { config } = require('../../config');
const { escape, send } = require('../../utils/webPage');

const router = express.Router();

const APP_PATHS = ['/post/*', '/u/*'];
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

router.get('/.well-known/assetlinks.json', (req, res) => {
    const { appId, androidCertSha256 } = config.mobile;
    if (!androidCertSha256.length) return res.status(404).json([]);
    res.set('Cache-Control', 'public, max-age=3600');
    res.json([{
        relation: ['delegate_permission/common.handle_all_urls'],
        target: {
            namespace: 'android_app',
            package_name: appId,
            sha256_cert_fingerprints: androidCertSha256,
        },
    }]);
});

router.get('/.well-known/apple-app-site-association', (req, res) => {
    const { appId, appleTeamId } = config.mobile;
    if (!appleTeamId) return res.status(404).json({});
    res.set('Cache-Control', 'public, max-age=3600');
    res.json({
        applinks: {
            details: [{
                appIDs: [`${appleTeamId}.${appId}`],
                components: APP_PATHS.map((path) => ({ '/': path })),
            }],
        },
    });
});

const storeButtons = () => {
    const { androidStoreUrl, iosStoreUrl } = config.mobile;
    const links = [];
    if (iosStoreUrl) links.push(`<a class="btn" href="${escape(iosStoreUrl)}">Descargar para iPhone</a>`);
    if (androidStoreUrl) links.push(`<a class="btn" href="${escape(androidStoreUrl)}">Descargar para Android</a>`);
    return links.length
        ? links.join('')
        : '<p>La app estará disponible pronto en las tiendas.</p>';
};

const landing = (what) => (req, res) => {
    if (!UUID.test(req.params.id)) {
        return send(res, 404, 'No encontrado', '<h1>No encontramos este enlace</h1>');
    }
    res.set('X-Robots-Tag', 'noindex');
    return send(res, 200, 'Abrir en Nexus', `
<h1>${escape(what)} en Nexus</h1>
<p>Instala Nexus o ábrela desde tu teléfono para verlo.</p>
${storeButtons()}`);
};

router.get('/post/:id', landing('Una publicación'));
router.get('/u/:id', landing('Un perfil'));

module.exports = router;
