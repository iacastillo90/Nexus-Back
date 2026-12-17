/**
 * Bloqueos y reportes. Las tiendas exigen que una red social deje bloquear
 * cuentas y reportar contenido; aquí vive esa lógica.
 */
const { Op } = require('sequelize');
const { sequelize, Block, Follow, Report, Post, User } = require('../../models');
const { NotFoundError, ValidationError } = require('../../utils/errors');
const logger = require('../../utils/logger');

const REASONS = ['spam', 'harassment', 'hate', 'violence', 'sexual', 'self_harm', 'misinformation', 'other'];

/** Ids de las cuentas que el usuario bloqueó o que lo bloquearon. */
async function blockedIds(userId) {
    if (!userId) return [];
    const rows = await Block.findAll({
        where: { [Op.or]: [{ blockerId: userId }, { blockedId: userId }] },
        attributes: ['blockerId', 'blockedId'],
        raw: true,
    });
    const ids = new Set();
    for (const r of rows) ids.add(r.blockerId === userId ? r.blockedId : r.blockerId);
    return [...ids];
}

/**
 * Quita de una lista lo escrito por cuentas bloqueadas en cualquier sentido.
 * @template T
 * @param {string} viewerId
 * @param {T[]} items
 * @param {(item: T) => string} authorOf
 * @returns {Promise<T[]>}
 */
async function hideBlocked(viewerId, items, authorOf = (i) => i.userId) {
    if (!items.length) return items;
    const hidden = new Set(await blockedIds(viewerId));
    if (!hidden.size) return items;
    return items.filter((i) => !hidden.has(authorOf(i)));
}

async function findUser(userId) {
    const user = await User.findByPk(userId, { attributes: ['id', 'isActive'] });
    if (!user || !user.isActive) throw new NotFoundError('Usuario no encontrado.');
    return user;
}

/** Bloquea una cuenta y deja de seguirse en ambos sentidos. */
async function blockUser(blockerId, blockedId) {
    if (blockerId === blockedId) throw new ValidationError('No puedes bloquearte a ti mismo.');
    await findUser(blockedId);
    await sequelize.transaction(async (transaction) => {
        await Block.findOrCreate({ where: { blockerId, blockedId }, transaction });
        await Follow.destroy({
            where: {
                [Op.or]: [
                    { followerId: blockerId, followingId: blockedId },
                    { followerId: blockedId, followingId: blockerId },
                ],
            },
            transaction,
        });
    });
    return { blocked: true };
}

async function unblockUser(blockerId, blockedId) {
    await Block.destroy({ where: { blockerId, blockedId } });
    return { blocked: false };
}

/** Cuentas que el usuario bloqueó, la más reciente primero. */
async function listBlocked(userId, { limit, offset }) {
    const rows = await Block.findAll({
        where: { blockerId: userId },
        include: [{ model: User, as: 'blocked', attributes: ['id', 'username', 'avatarUrl'] }],
        order: [['createdAt', 'DESC']],
        limit,
        offset,
    });
    return rows
        .filter((r) => r.blocked)
        .map((r) => ({
            id: r.blocked.id,
            username: r.blocked.username,
            avatarUrl: r.blocked.avatarUrl,
            blockedAt: r.createdAt,
        }));
}

/**
 * Reporta una publicación o una cuenta. Un mismo reporte pendiente no se
 * duplica: se devuelve el que ya existe.
 */
async function report(reporterId, { postId = null, userId = null, reason, details = null }) {
    if (!REASONS.includes(reason)) throw new ValidationError('Motivo de reporte no válido.');
    let reportedUserId = userId;
    if (postId) {
        const post = await Post.findByPk(postId, { attributes: ['id', 'userId'] });
        if (!post) throw new NotFoundError('Publicación no encontrada.');
        reportedUserId = post.userId;
    } else {
        await findUser(userId);
    }
    if (reportedUserId === reporterId && !postId) {
        throw new ValidationError('No puedes reportar tu propia cuenta.');
    }

    const text = details ? `${reason}: ${String(details).trim()}`.slice(0, 255) : reason;
    const where = {
        reporterId,
        status: 'pending',
        ...(postId ? { reportedPostId: postId } : { reportedUserId, reportedPostId: null }),
    };
    const existing = await Report.findOne({ where });
    if (existing) return { id: existing.id, status: existing.status, created: false };

    const created = await Report.create({
        reporterId,
        reportedUserId,
        reportedPostId: postId,
        reason: text,
    });
    logger.warn(`[Moderation] Nuevo reporte ${created.id} (${reason}) ${postId ? `post ${postId}` : `usuario ${reportedUserId}`}`);
    return { id: created.id, status: created.status, created: true };
}

module.exports = { REASONS, blockedIds, hideBlocked, blockUser, unblockUser, listBlocked, report };
