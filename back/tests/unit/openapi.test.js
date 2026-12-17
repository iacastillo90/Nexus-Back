/**
 * El contrato docs/openapi.yaml debe cubrir cada ruta del servidor, y solo esas.
 */
const fs = require('fs');
const path = require('path');
const yaml = require('js-yaml');

const MOUNTS = {
    auth: 'modules/auth/auth.routes',
    users: 'modules/users/user.routes',
    posts: 'modules/content/post.routes',
    feed: 'modules/content/feed.routes',
    search: 'modules/search/search.routes',
    notifications: 'modules/notifications/notification.routes',
    voice: 'modules/communications/voice.routes',
    audio: 'modules/communications/audio.routes',
    graph: 'modules/communications/graph.routes',
    echo: 'modules/communications/echo.routes',
    vibes: 'modules/communications/vibes.routes',
    challenges: 'modules/content/challenge.routes',
    dreams: 'modules/content/dream.routes',
    verify: 'modules/verification/verification.routes',
    payments: 'modules/payments/payment.routes',
    media: 'modules/media/media.routes',
    comments: 'modules/social/comment.routes',
    layers: 'modules/social/layer.routes',
    reports: 'modules/social/moderation.routes',
    assist: 'modules/assist/assist.routes',
};

const src = (f) => require(path.join(__dirname, '../../src', f));

function serverRoutes() {
    const out = new Set();
    const dump = (prefix, router) => {
        for (const layer of router.stack) {
            if (!layer.route) continue;
            const p = `/${prefix}${layer.route.path === '/' ? '' : layer.route.path}`.replace(/:(\w+)/g, '{$1}');
            for (const m of Object.keys(layer.route.methods)) out.add(`${m.toUpperCase()} ${p}`);
        }
    };
    for (const [prefix, file] of Object.entries(MOUNTS)) dump(prefix, src(file));
    const chat = src('modules/chat/chat.routes');
    dump('conversations', chat.conversations);
    dump('messages', chat.messages);
    return out;
}

describe('docs/openapi.yaml', () => {
    const spec = yaml.load(fs.readFileSync(path.join(__dirname, '../../docs/openapi.yaml'), 'utf8'));
    const documented = new Set();
    for (const [p, ops] of Object.entries(spec.paths)) {
        for (const m of Object.keys(ops)) documented.add(`${m.toUpperCase()} ${p}`);
    }

    it('mounts every module listed here', () => {
        const index = fs.readFileSync(path.join(__dirname, '../../src/routes/index.js'), 'utf8');
        const mounted = [...index.matchAll(/router\.use\('\/([\w-]+)'/g)].map((m) => m[1]).sort();
        expect(mounted).toEqual([...Object.keys(MOUNTS), 'conversations', 'messages'].sort());
    });

    it('documents every server route', () => {
        const missing = [...serverRoutes()].filter((r) => !documented.has(r));
        expect(missing).toEqual([]);
    });

    it('documents no route the server lacks', () => {
        const server = serverRoutes();
        expect([...documented].filter((r) => !server.has(r))).toEqual([]);
    });

    it('resolves every schema reference', () => {
        const refs = JSON.stringify(spec).match(/#\/components\/schemas\/\w+/g) || [];
        const missing = [...new Set(refs)].map((r) => r.split('/').pop()).filter((n) => !spec.components.schemas[n]);
        expect(missing).toEqual([]);
    });
});
