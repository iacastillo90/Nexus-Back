/**
 * Búsqueda unificada para la app: personas, publicaciones y etiquetas.
 * Cada resultado tiene la forma { id, type, title, subtitle, imageUrl, metadata }.
 */
const { Op } = require('sequelize');
const { User, Post, Block } = require('../../models');
const searchService = require('./search.service');
const logger = require('../../utils/logger');

const TYPES = ['all', 'user', 'post', 'tag'];
const TAG_RE = /#([\p{L}\p{N}_]{2,40})/gu;
const TRENDING_WINDOW_DAYS = 7;
const TRENDING_SAMPLE = 2000;

const escapeLike = (s) => s.replace(/[\\%_]/g, (c) => `\\${c}`);
const excerpt = (text, n = 80) => (text.length > n ? `${text.slice(0, n - 1).trimEnd()}…` : text);

function extractTags(content) {
    const tags = new Set();
    for (const m of String(content || '').matchAll(TAG_RE)) tags.add(m[1].toLowerCase());
    return tags;
}

async function blockedIds(userId) {
    const rows = await Block.findAll({
        where: { [Op.or]: [{ blockerId: userId }, { blockedId: userId }] },
        attributes: ['blockerId', 'blockedId'],
        raw: true,
    });
    const ids = new Set();
    for (const r of rows) ids.add(r.blockerId === userId ? r.blockedId : r.blockerId);
    return [...ids];
}

function presentUser(u) {
    const name = [u.firstName, u.lastName].filter(Boolean).join(' ');
    return {
        id: u.id,
        type: 'user',
        title: name || u.username,
        subtitle: `@${u.username}`,
        imageUrl: u.avatarUrl || null,
        metadata: { username: u.username, isVerified: Boolean(u.isVerified) },
    };
}

function presentPostResult(p) {
    const urls = Array.isArray(p.mediaUrls) ? p.mediaUrls : [];
    const image = urls.find((u) => !/\/video\/upload\//.test(u)) || null;
    return {
        id: p.id,
        type: 'post',
        title: excerpt(p.content),
        subtitle: p.author ? `@${p.author.username}` : '',
        imageUrl: image,
        metadata: { authorId: p.userId, createdAt: p.createdAt },
    };
}

const presentTag = (tag, count) => ({
    id: `tag:${tag}`,
    type: 'tag',
    title: `#${tag}`,
    subtitle: count === 1 ? '1 publicación' : `${count} publicaciones`,
    imageUrl: null,
    metadata: { tag, count },
});

async function searchUsers(viewerId, q, { limit, offset }, excluded) {
    const like = `%${escapeLike(q)}%`;
    const rows = await User.findAll({
        where: {
            isActive: true,
            id: { [Op.notIn]: [viewerId, ...excluded] },
            [Op.or]: [
                { username: { [Op.like]: like } },
                { firstName: { [Op.like]: like } },
                { lastName: { [Op.like]: like } },
            ],
        },
        attributes: ['id', 'username', 'firstName', 'lastName', 'avatarUrl', 'isVerified'],
        order: [['username', 'ASC']],
        limit,
        offset,
    });
    return rows.map(presentUser);
}

async function semanticIds(q, max) {
    try {
        return await searchService.search(q, max);
    } catch (err) {
        logger.warn(`[Discovery] Semantic search unavailable: ${err.message}`);
        return [];
    }
}

async function searchPosts(q, { limit, offset }, excluded) {
    const author = { model: User, as: 'author', attributes: ['id', 'username'], where: { isActive: true } };
    const authorFilter = excluded.length ? { userId: { [Op.notIn]: excluded } } : {};
    const want = offset + limit;

    // Primero lo semánticamente parecido (en su orden), luego coincidencias de texto.
    const ids = await semanticIds(q, Math.min(want, 100));
    const semantic = ids.length
        ? await Post.findAll({ where: { id: { [Op.in]: ids }, ...authorFilter }, include: [author] })
        : [];
    const byId = new Map(semantic.map((p) => [p.id, p]));
    const ordered = ids.map((id) => byId.get(id)).filter(Boolean);

    const text = await Post.findAll({
        where: {
            content: { [Op.like]: `%${escapeLike(q)}%` },
            ...(ordered.length ? { id: { [Op.notIn]: ordered.map((p) => p.id) } } : {}),
            ...authorFilter,
        },
        include: [author],
        order: [['createdAt', 'DESC']],
        limit: want,
    });

    return [...ordered, ...text].slice(offset, offset + limit).map((p) => presentPostResult(p.toJSON()));
}

async function tagCounts(where, sample = TRENDING_SAMPLE) {
    const rows = await Post.findAll({
        where,
        attributes: ['content'],
        order: [['createdAt', 'DESC']],
        limit: sample,
        raw: true,
    });
    const counts = new Map();
    for (const r of rows) {
        for (const tag of extractTags(r.content)) counts.set(tag, (counts.get(tag) || 0) + 1);
    }
    return counts;
}

async function searchTags(q, { limit, offset }) {
    const term = q.replace(/^#/, '').toLowerCase();
    if (!term) return [];
    const counts = await tagCounts({ content: { [Op.like]: `%#${escapeLike(term)}%` } });
    return [...counts.entries()]
        .filter(([tag]) => tag.startsWith(term))
        .sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))
        .slice(offset, offset + limit)
        .map(([tag, n]) => presentTag(tag, n));
}

/**
 * @param {string} viewerId
 * @param {{ q: string, type?: string, limit: number, offset: number }} params
 */
async function search(viewerId, { q, type = 'all', limit, offset }) {
    const query = q.trim();
    const excluded = await blockedIds(viewerId);
    if (type === 'user') return searchUsers(viewerId, query, { limit, offset }, excluded);
    if (type === 'tag') return searchTags(query, { limit, offset });
    if (type === 'post') return searchPosts(query, { limit, offset }, excluded);
    if (query.startsWith('#')) return searchTags(query, { limit, offset });
    // Las páginas siguientes de "Todo" solo traen más publicaciones.
    if (offset > 0) return searchPosts(query, { limit, offset }, excluded);

    // "Todo": en la primera página, algunas personas y etiquetas antes de las publicaciones.
    const [users, tags, posts] = await Promise.all([
        searchUsers(viewerId, query, { limit: 5, offset: 0 }, excluded),
        searchTags(query, { limit: 5, offset: 0 }),
        searchPosts(query, { limit, offset }, excluded),
    ]);
    return [...users, ...tags, ...posts];
}

async function trendingTags(limit = 10) {
    const since = new Date(Date.now() - TRENDING_WINDOW_DAYS * 24 * 60 * 60 * 1000);
    const counts = await tagCounts({ createdAt: { [Op.gte]: since }, content: { [Op.like]: '%#%' } });
    return [...counts.entries()]
        .sort((a, b) => b[1] - a[1] || a[0].localeCompare(b[0]))
        .slice(0, limit)
        .map(([tag, n]) => presentTag(tag, n));
}

module.exports = { search, trendingTags, extractTags, TYPES };
