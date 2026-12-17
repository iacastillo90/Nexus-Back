/**
 * Resultado de verificación con la forma que usa la app (VerificationResultModel).
 * Se puede consultar por el ADN (64 hex) o por el id de la publicación.
 */
const { Post, User, ContentSignature } = require('../../models');
const contentDNAService = require('./contentDNA.service');

const DNA_RE = /^[a-f0-9]{64}$/i;
const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

const isDna = (s) => typeof s === 'string' && DNA_RE.test(s);
const isPostId = (s) => typeof s === 'string' && UUID_RE.test(s);

/**
 * Saca el ADN de lo que lee el escáner: el hash solo, o un enlace que lo lleve
 * (…/verify/<hash> o ?dna=<hash>).
 * @returns {string|null}
 */
function dnaFromQr(raw) {
    const text = String(raw || '').trim();
    if (isDna(text)) return text.toLowerCase();
    const match = text.match(/(?:\/verify\/|[?&]dna=)([a-f0-9]{64})(?![a-f0-9])/i);
    return match ? match[1].toLowerCase() : null;
}

function unknown(ref) {
    return {
        contentId: ref,
        contentDNA: isDna(ref) ? ref.toLowerCase() : '',
        status: 'unknown',
        authenticityScore: 0,
        verifiedAt: new Date().toISOString(),
        originalAuthor: null,
        originalSource: null,
        originalDate: null,
        modifications: [],
        isValid: false,
    };
}

async function authorName(authorId) {
    if (!authorId) return null;
    const user = await User.findByPk(authorId, { attributes: ['username', 'isActive'] });
    return user && user.isActive ? user.username : null;
}

/**
 * @param {string} ref - ADN o id de publicación.
 * @returns {Promise<object>} con `status` verified | unknown.
 */
async function verify(ref) {
    let dna = null;
    let post = null;
    if (isDna(ref)) {
        dna = ref.toLowerCase();
        post = await Post.findOne({ where: { contentDna: dna }, attributes: ['id', 'userId', 'createdAt'] });
    } else if (isPostId(ref)) {
        post = await Post.findByPk(ref, { attributes: ['id', 'userId', 'createdAt', 'contentDna'] });
        dna = post && post.contentDna;
    }
    if (!dna) return unknown(ref);

    const check = await contentDNAService.verifyContentDNA(dna);
    if (!check.isValid) return unknown(ref);

    const signature = await ContentSignature.findOne({ where: { dnaHash: dna }, attributes: ['authorId', 'timestamp'] });
    const authorId = (signature && signature.authorId) || check.authorId || (post && post.userId);
    const ts = Number((signature && signature.timestamp) || check.timestamp);
    return {
        contentId: post ? post.id : dna,
        contentDNA: dna,
        status: 'verified',
        authenticityScore: 1,
        verifiedAt: new Date().toISOString(),
        originalAuthor: await authorName(authorId),
        originalSource: 'Nexus',
        originalDate: Number.isFinite(ts) && ts > 0 ? new Date(ts).toISOString() : (post ? post.createdAt : null),
        // Las publicaciones no se editan; si eso cambia, aquí van los cambios.
        modifications: [],
        isValid: true,
        // Forma anterior, para clientes viejos.
        metadata: { authorId, timestamp: Number.isFinite(ts) ? ts : null, postId: post ? post.id : null },
    };
}

/** ADN de una publicación (o el mismo ADN si ya lo es). */
async function dnaOf(ref) {
    if (isDna(ref)) return ref.toLowerCase();
    if (!isPostId(ref)) return null;
    const post = await Post.findByPk(ref, { attributes: ['contentDna'] });
    return post ? post.contentDna || null : null;
}

module.exports = { verify, dnaOf, dnaFromQr, isDna, isPostId };
