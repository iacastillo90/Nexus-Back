/**
 * Forma pública de publicaciones, comentarios y perfiles, tal como la lee la
 * app. Calcula conteos y "me gusta / guardado" en pocas consultas por página.
 */
const { Op, fn, col } = require('sequelize');
const { Like, Comment, Bookmark, CommentLike, User } = require('../../models');

const AUTHOR_ATTRS = ['id', 'username', 'avatarUrl', 'karmaPoints'];

/** Cuenta filas agrupadas por una columna: { id: n } */
async function countBy(Model, key, ids) {
    if (!ids.length) return {};
    const rows = await Model.findAll({
        attributes: [key, [fn('COUNT', col('id')), 'n']],
        where: { [key]: { [Op.in]: ids } },
        group: [key],
        raw: true,
    });
    return Object.fromEntries(rows.map((r) => [r[key], Number(r.n)]));
}

/** Ids que el usuario marcó: Set */
async function markedBy(Model, key, ids, userId) {
    if (!ids.length || !userId) return new Set();
    const rows = await Model.findAll({ attributes: [key], where: { userId, [key]: { [Op.in]: ids } }, raw: true });
    return new Set(rows.map((r) => r[key]));
}

function mediaTypeOf(urls) {
    if (!urls || !urls.length) return null;
    return /\/video\/upload\//.test(urls[0]) ? 'video' : 'image';
}

/**
 * @param {import('sequelize').Model[]|object[]} posts - con `author` incluido.
 * @param {string} [viewerId]
 */
async function presentPosts(posts, viewerId) {
    const list = posts.map((p) => (typeof p.toJSON === 'function' ? p.toJSON() : p));
    const ids = list.map((p) => p.id);
    const [likes, comments, liked, saved] = await Promise.all([
        countBy(Like, 'postId', ids),
        countBy(Comment, 'postId', ids),
        markedBy(Like, 'postId', ids, viewerId),
        markedBy(Bookmark, 'postId', ids, viewerId),
    ]);

    return list.map((p) => {
        const mediaUrls = Array.isArray(p.mediaUrls) ? p.mediaUrls : [];
        const coords = p.geolocation && p.geolocation.coordinates;
        return {
            id: p.id,
            userId: p.userId,
            username: p.author ? p.author.username : null,
            userAvatar: p.author ? p.author.avatarUrl : null,
            userKarma: (p.author && p.author.karmaPoints) || 0,
            content: p.content,
            mediaUrls,
            mediaType: mediaTypeOf(mediaUrls),
            likesCount: likes[p.id] || 0,
            commentsCount: comments[p.id] || 0,
            sharesCount: 0,
            isLiked: liked.has(p.id),
            isBookmarked: saved.has(p.id),
            contentDNA: p.contentDna || null,
            visibility: p.visibility || 'PUBLIC',
            realityLayer: p.realityLayer || null,
            locationName: p.locationName || null,
            location: coords ? { lat: coords[1], lng: coords[0] } : null,
            metadata: p.arMetadata || null,
            sentiment: p.sentiment || null,
            createdAt: p.createdAt,
            updatedAt: p.updatedAt,
        };
    });
}

async function presentPost(post, viewerId) {
    return (await presentPosts([post], viewerId))[0];
}

async function presentComments(comments, viewerId) {
    const list = comments.map((c) => (typeof c.toJSON === 'function' ? c.toJSON() : c));
    const ids = list.map((c) => c.id);
    const [likes, liked] = await Promise.all([
        countBy(CommentLike, 'commentId', ids),
        markedBy(CommentLike, 'commentId', ids, viewerId),
    ]);
    return list.map((c) => ({
        id: c.id,
        postId: c.postId,
        userId: c.userId,
        username: c.author ? c.author.username : '',
        userAvatar: c.author ? c.author.avatarUrl : null,
        userKarma: (c.author && c.author.karmaPoints) || 0,
        content: c.content,
        likesCount: likes[c.id] || 0,
        isLiked: liked.has(c.id),
        createdAt: c.createdAt,
        updatedAt: c.updatedAt,
    }));
}

/** Para incluir el autor en consultas de publicaciones o comentarios. */
const authorInclude = () => ({ model: User, as: 'author', attributes: AUTHOR_ATTRS });

module.exports = { presentPosts, presentPost, presentComments, authorInclude, AUTHOR_ATTRS };
