/**
 * Interacciones sociales: me gusta, guardados, comentarios, seguidores y
 * perfiles. Todas las acciones son idempotentes (repetirlas no duplica).
 */
const { Op } = require('sequelize');
const {
    sequelize, Post, Like, Bookmark, Comment, CommentLike, Follow, Block, Profile, User,
} = require('../../models');
const { NotFoundError, ForbiddenError, ValidationError } = require('../../utils/errors');
const notifications = require('../notifications/notification.service');
const { presentPosts, presentComments, presentPost, authorInclude } = require('./presenter');
const { hideBlocked } = require('./moderation.service');
const { visibleWhere, canView } = require('../content/visibility');

/** La publicación, si existe y `viewerId` puede verla. */
async function findPost(postId, viewerId) {
    const post = await Post.findByPk(postId, { attributes: ['id', 'userId', 'visibility'] });
    if (!post || !(await canView(post, viewerId))) throw new NotFoundError('Publicación no encontrada.');
    return post;
}

/** ¿Alguno bloqueó al otro? */
async function isBlocked(a, b) {
    const n = await Block.count({
        where: { [Op.or]: [{ blockerId: a, blockedId: b }, { blockerId: b, blockedId: a }] },
    });
    return n > 0;
}

// ---------- Publicaciones ----------

async function likePost(userId, postId) {
    const post = await findPost(postId, userId);
    if (await isBlocked(userId, post.userId)) throw new ForbiddenError('No puedes interactuar con esta cuenta.');
    const [, created] = await Like.findOrCreate({ where: { userId, postId } });
    if (created) await notifications.notify({ recipientId: post.userId, senderId: userId, type: 'like', postId });
    return { liked: true, likesCount: await Like.count({ where: { postId } }) };
}

async function unlikePost(userId, postId) {
    await findPost(postId, userId);
    await Like.destroy({ where: { userId, postId } });
    return { liked: false, likesCount: await Like.count({ where: { postId } }) };
}

async function bookmarkPost(userId, postId) {
    await findPost(postId, userId);
    await Bookmark.findOrCreate({ where: { userId, postId } });
    return { bookmarked: true };
}

async function unbookmarkPost(userId, postId) {
    await Bookmark.destroy({ where: { userId, postId } });
    return { bookmarked: false };
}

async function listBookmarks(userId, { limit, offset }) {
    const rows = await Bookmark.findAll({
        where: { userId }, order: [['createdAt', 'DESC']], limit, offset, attributes: ['postId'],
    });
    const posts = await Post.findAll({
        where: { id: rows.map((r) => r.postId), ...visibleWhere(userId) }, include: [authorInclude()],
    });
    const byId = new Map(posts.map((p) => [p.id, p]));
    const ordered = rows.map((r) => byId.get(r.postId)).filter(Boolean);
    return presentPosts(await hideBlocked(userId, ordered), userId);
}

// ---------- Comentarios ----------

async function listComments(viewerId, postId, { limit, offset }) {
    await findPost(postId, viewerId);
    const rows = await Comment.findAll({
        where: { postId }, include: [authorInclude()], order: [['createdAt', 'ASC']], limit, offset,
    });
    return presentComments(await hideBlocked(viewerId, rows), viewerId);
}

async function addComment(userId, postId, content) {
    const post = await findPost(postId, userId);
    if (await isBlocked(userId, post.userId)) throw new ForbiddenError('No puedes interactuar con esta cuenta.');
    const comment = await Comment.create({ userId, postId, content });
    await notifications.notify({ recipientId: post.userId, senderId: userId, type: 'comment', postId });
    const full = await Comment.findByPk(comment.id, { include: [authorInclude()] });
    return (await presentComments([full], userId))[0];
}

async function findComment(commentId, viewerId, { asAdmin = false } = {}) {
    const comment = await Comment.findByPk(commentId, {
        include: [{ model: Post, as: 'post', attributes: ['id', 'userId', 'visibility'] }],
    });
    if (!comment || (!asAdmin && comment.post && !(await canView(comment.post, viewerId)))) {
        throw new NotFoundError('Comentario no encontrado.');
    }
    return comment;
}

/** Lo borra su autor, el dueño de la publicación o un admin. */
async function deleteComment(user, commentId) {
    const comment = await findComment(commentId, user.id, { asAdmin: user.role === 'admin' });
    const canDelete = comment.userId === user.id
        || (comment.post && comment.post.userId === user.id)
        || user.role === 'admin';
    if (!canDelete) throw new ForbiddenError('No puedes borrar este comentario.');
    await comment.destroy();
}

async function likeComment(userId, commentId) {
    const comment = await findComment(commentId, userId);
    const [, created] = await CommentLike.findOrCreate({ where: { userId, commentId } });
    if (created) {
        await notifications.notify({ recipientId: comment.userId, senderId: userId, type: 'comment_like', postId: comment.postId });
    }
    return { liked: true, likesCount: await CommentLike.count({ where: { commentId } }) };
}

async function unlikeComment(userId, commentId) {
    await findComment(commentId, userId);
    await CommentLike.destroy({ where: { userId, commentId } });
    return { liked: false, likesCount: await CommentLike.count({ where: { commentId } }) };
}

// ---------- Seguidores ----------

async function findActiveUser(userId) {
    const user = await User.findOne({ where: { id: userId, isActive: true } });
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    return user;
}

async function follow(followerId, followingId) {
    if (followerId === followingId) throw new ValidationError('No puedes seguirte a ti mismo.');
    await findActiveUser(followingId);
    if (await isBlocked(followerId, followingId)) throw new ForbiddenError('No puedes seguir a esta cuenta.');
    const [, created] = await Follow.findOrCreate({ where: { followerId, followingId } });
    if (created) await notifications.notify({ recipientId: followingId, senderId: followerId, type: 'follow' });
    return { following: true };
}

async function unfollow(followerId, followingId) {
    await Follow.destroy({ where: { followerId, followingId } });
    return { following: false };
}

/**
 * Seguidores o seguidos de una cuenta, del más reciente al más antiguo.
 * Quien mira no ve cuentas suspendidas ni las que bloqueó o lo bloquearon.
 */
async function listFollows(userId, direction, { limit, offset }, viewerId = userId) {
    await findActiveUser(userId);
    if (userId !== viewerId && await isBlocked(userId, viewerId)) throw new NotFoundError('Usuario no encontrado.');
    const where = direction === 'followers' ? { followingId: userId } : { followerId: userId };
    const key = direction === 'followers' ? 'followerId' : 'followingId';
    const rows = await Follow.findAll({ where, order: [['createdAt', 'DESC']], limit, offset, attributes: [key] });
    const users = await User.findAll({
        where: { id: rows.map((r) => r[key]), isActive: true },
        attributes: ['id', 'username', 'avatarUrl', 'firstName', 'lastName'],
    });
    const byId = new Map(users.map((u) => [u.id, u.toJSON()]));
    const ordered = rows.map((r) => byId.get(r[key])).filter(Boolean);
    return hideBlocked(viewerId, ordered, (u) => u.id);
}

// ---------- Perfiles ----------

/**
 * Perfil público. El correo solo va en el propio.
 * @param {string} userId
 * @param {string} viewerId
 * @param {object} karma - ya calculado
 */
async function getProfile(userId, viewerId, karma) {
    const user = await findActiveUser(userId);
    const isSelf = userId === viewerId;
    if (!isSelf && await isBlocked(userId, viewerId)) throw new NotFoundError('Usuario no encontrado.');

    const [profile, followersCount, followingCount, postsCount, isFollowing] = await Promise.all([
        Profile.findOne({ where: { userId } }),
        Follow.count({ where: { followingId: userId } }),
        Follow.count({ where: { followerId: userId } }),
        Post.count({ where: { userId, ...visibleWhere(viewerId) } }),
        isSelf ? Promise.resolve(0) : Follow.count({ where: { followerId: viewerId, followingId: userId } }),
    ]);

    return {
        id: user.id,
        username: user.username,
        ...(isSelf ? { email: user.email } : {}),
        firstName: user.firstName,
        lastName: user.lastName,
        avatar: (profile && profile.profilePictureUrl) || user.avatarUrl || null,
        coverImage: profile ? profile.coverPhotoUrl : null,
        bio: profile ? profile.bio : null,
        location: profile ? profile.location : null,
        website: profile ? profile.website : null,
        followersCount,
        followingCount,
        postsCount,
        karma,
        badges: [],
        createdAt: user.createdAt,
        isFollowing: isSelf ? null : isFollowing > 0,
        isPremium: user.isPremium,
    };
}

/** Cambia los datos del perfil propio (solo los campos permitidos). */
async function updateProfile(userId, data) {
    const changes = {};
    if (data.bio !== undefined) changes.bio = data.bio;
    if (data.location !== undefined) changes.location = data.location;
    if (data.website !== undefined) changes.website = data.website;
    if (data.avatar !== undefined) changes.profilePictureUrl = data.avatar;
    if (data.coverImage !== undefined) changes.coverPhotoUrl = data.coverImage;

    await sequelize.transaction(async (transaction) => {
        const [profile] = await Profile.findOrCreate({ where: { userId }, transaction });
        await profile.update(changes, { transaction });
        if (data.avatar !== undefined) await User.update({ avatarUrl: data.avatar }, { where: { id: userId }, transaction });
    });
}

/** Publicaciones de un usuario. */
async function listUserPosts(userId, viewerId, { limit, offset }) {
    await findActiveUser(userId);
    if (userId !== viewerId && await isBlocked(userId, viewerId)) throw new NotFoundError('Usuario no encontrado.');
    const posts = await Post.findAll({
        where: { userId, ...visibleWhere(viewerId) }, include: [authorInclude()], order: [['createdAt', 'DESC']], limit, offset,
    });
    return presentPosts(posts, viewerId);
}

module.exports = {
    likePost, unlikePost, bookmarkPost, unbookmarkPost, listBookmarks,
    listComments, addComment, deleteComment, likeComment, unlikeComment,
    follow, unfollow, listFollows, getProfile, updateProfile, listUserPosts,
    isBlocked, presentPost,
};
