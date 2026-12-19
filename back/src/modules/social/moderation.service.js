/**
 * Bloqueos y reportes. Las tiendas exigen que una red social deje bloquear
 * cuentas y reportar contenido; aquí vive esa lógica.
 */
const { Op } = require('sequelize');
const { sequelize, Block, Follow, Report, Post, User } = require('../../models');
const { NotFoundError, ValidationError } = require('../../utils/errors');
const logger = require('../../utils/logger');
const { canView } = require('../content/visibility');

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
        const post = await Post.findByPk(postId, { attributes: ['id', 'userId', 'visibility'] });
        if (!post || !(await canView(post, reporterId))) throw new NotFoundError('Publicación no encontrada.');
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

// ---------- Panel de moderación (solo admins) ----------

const STATUSES = ['pending', 'reviewed', 'resolved'];
const ACTIONS = ['dismiss', 'remove_post', 'suspend_user'];
const excerpt = (text, n = 280) => (text && text.length > n ? `${text.slice(0, n - 1)}…` : text || '');

/** Cuántos reportes pendientes tiene cada publicación o cuenta. */
async function pendingCounts(column, ids) {
    if (!ids.length) return {};
    const rows = await Report.findAll({
        where: { status: 'pending', [column]: { [Op.in]: ids } },
        attributes: [column, [sequelize.fn('COUNT', sequelize.col('id')), 'n']],
        group: [column],
        raw: true,
    });
    return Object.fromEntries(rows.map((r) => [r[column], Number(r.n)]));
}

/**
 * Reportes para revisar, los más antiguos primero.
 * @param {{ status?: string, limit: number, offset: number }} params
 */
async function listReports({ status = 'pending', limit, offset }) {
    const rows = await Report.findAll({
        where: { status },
        include: [
            { model: User, as: 'reporter', attributes: ['id', 'username'] },
            { model: User, as: 'reportedUser', attributes: ['id', 'username', 'avatarUrl', 'isActive'] },
            { model: Post, as: 'reportedPost', attributes: ['id', 'userId', 'content', 'mediaUrls', 'visibility', 'createdAt'] },
        ],
        order: [['createdAt', status === 'pending' ? 'ASC' : 'DESC']],
        limit,
        offset,
    });
    const postIds = rows.map((r) => r.reportedPostId).filter(Boolean);
    const userIds = rows.map((r) => r.reportedUserId).filter(Boolean);
    const [byPost, byUser] = await Promise.all([
        pendingCounts('reportedPostId', postIds),
        pendingCounts('reportedUserId', userIds),
    ]);

    return rows.map((r) => {
        const [reason, ...rest] = String(r.reason).split(': ');
        const post = r.reportedPost;
        return {
            id: r.id,
            status: r.status,
            reason,
            details: rest.length ? rest.join(': ') : null,
            createdAt: r.createdAt,
            reporter: r.reporter ? { id: r.reporter.id, username: r.reporter.username } : null,
            user: r.reportedUser ? {
                id: r.reportedUser.id,
                username: r.reportedUser.username,
                avatarUrl: r.reportedUser.avatarUrl,
                isActive: r.reportedUser.isActive,
            } : null,
            post: post ? {
                id: post.id,
                content: excerpt(post.content),
                mediaUrls: Array.isArray(post.mediaUrls) ? post.mediaUrls : [],
                visibility: post.visibility,
                createdAt: post.createdAt,
            } : null,
            pendingReports: post ? (byPost[post.id] || 1) : (byUser[r.reportedUserId] || 1),
        };
    });
}

/** Suspende una cuenta: no puede entrar y su contenido deja de verse. */
async function suspendUser(adminId, userId) {
    if (adminId === userId) throw new ValidationError('No puedes suspender tu propia cuenta.');
    const user = await User.findByPk(userId, { attributes: ['id', 'isActive'] });
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    await user.update({ isActive: false });
    await require('../auth/token.service').revokeAllForUser(userId);
    await require('../auth/accessBlock').block(userId);
    await Report.update({ status: 'resolved' }, { where: { reportedUserId: userId, status: 'pending' } });
    logger.warn(`[Moderation] Admin ${adminId} suspendió la cuenta ${userId}`);
}

/** Vuelve a activar una cuenta suspendida. */
async function reactivateUser(adminId, userId) {
    const user = await User.findByPk(userId, { attributes: ['id', 'isActive'] });
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    await user.update({ isActive: true });
    await require('../auth/accessBlock').unblock(userId);
    logger.warn(`[Moderation] Admin ${adminId} reactivó la cuenta ${userId}`);
    return { id: user.id, isActive: true };
}

/**
 * Decide sobre un reporte.
 * - dismiss: no infringe las normas.
 * - remove_post: borra la publicación (y con ella sus reportes).
 * - suspend_user: suspende al autor o a la cuenta reportada.
 */
async function resolveReport(adminId, reportId, action) {
    if (!ACTIONS.includes(action)) throw new ValidationError('Acción no válida.');
    const found = await Report.findByPk(reportId);
    if (!found) throw new NotFoundError('Reporte no encontrado.');

    if (action === 'dismiss') {
        await found.update({ status: 'reviewed' });
        logger.info(`[Moderation] Admin ${adminId} descartó el reporte ${reportId}`);
        return { id: found.id, status: 'reviewed', action };
    }

    if (action === 'remove_post') {
        if (!found.reportedPostId) throw new ValidationError('Este reporte no es de una publicación.');
        const post = await Post.findByPk(found.reportedPostId, { attributes: ['id', 'userId'] });
        if (!post) throw new NotFoundError('La publicación ya no existe.');
        await post.destroy();
        await require('../communications/audio.service').deletePostAudio(post.id);
        await require('../../services/cache.service').invalidate('posts:trending');
        logger.warn(`[Moderation] Admin ${adminId} borró la publicación ${post.id} (reporte ${reportId})`);
        return { id: found.id, status: 'resolved', action };
    }

    await suspendUser(adminId, found.reportedUserId);
    await found.update({ status: 'resolved' });
    return { id: found.id, status: 'resolved', action };
}

module.exports = {
    REASONS, STATUSES, ACTIONS,
    blockedIds, hideBlocked, blockUser, unblockUser, listBlocked, report,
    listReports, resolveReport, suspendUser, reactivateUser,
};
