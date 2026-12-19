/**
 * Controladores de interacciones sociales. Respuestas { success, data }.
 */
const service = require('./social.service');
const moderation = require('./moderation.service');
const { appKarma } = require('./karma');
const { readPage } = require('../../utils/pagination');

const handle = (fn) => async (req, res, next) => {
    try {
        const out = await fn(req, res);
        if (out === undefined) return;
        if (out === null) return res.status(204).end();
        res.status(out.status || 200).json({ success: true, data: out.data });
    } catch (err) {
        next(err);
    }
};

const me = (req) => req.user.id;
const targetUser = (req) => (!req.params.userId || req.params.userId === 'me' ? req.user.id : req.params.userId);

module.exports = {
    blockUser: handle(async (req) => ({ data: await moderation.blockUser(me(req), req.params.userId) })),
    unblockUser: handle(async (req) => ({ data: await moderation.unblockUser(me(req), req.params.userId) })),
    listBlocked: handle(async (req) => ({ data: await moderation.listBlocked(me(req), readPage(req.query)) })),

    likePost: handle(async (req) => ({ data: await service.likePost(me(req), req.params.id) })),
    unlikePost: handle(async (req) => ({ data: await service.unlikePost(me(req), req.params.id) })),
    bookmarkPost: handle(async (req) => ({ data: await service.bookmarkPost(me(req), req.params.id) })),
    unbookmarkPost: handle(async (req) => ({ data: await service.unbookmarkPost(me(req), req.params.id) })),
    listBookmarks: handle(async (req) => ({ data: await service.listBookmarks(me(req), readPage(req.query)) })),

    listComments: handle(async (req) => ({
        data: await service.listComments(me(req), req.params.id, readPage(req.query)),
    })),
    addComment: handle(async (req) => ({
        status: 201,
        data: await service.addComment(me(req), req.params.id, req.body.content),
    })),
    deleteComment: handle(async (req) => {
        await service.deleteComment(req.user, req.params.commentId);
        return null;
    }),
    likeComment: handle(async (req) => ({ data: await service.likeComment(me(req), req.params.commentId) })),
    unlikeComment: handle(async (req) => ({ data: await service.unlikeComment(me(req), req.params.commentId) })),

    follow: handle(async (req) => ({ data: await service.follow(me(req), req.params.userId) })),
    unfollow: handle(async (req) => ({ data: await service.unfollow(me(req), req.params.userId) })),
    followers: handle(async (req) => ({
        data: await service.listFollows(targetUser(req), 'followers', readPage(req.query), me(req)),
    })),
    following: handle(async (req) => ({
        data: await service.listFollows(targetUser(req), 'following', readPage(req.query), me(req)),
    })),

    getProfile: handle(async (req) => {
        const userId = targetUser(req);
        const karma = await appKarma(userId);
        return { data: await service.getProfile(userId, me(req), karma) };
    }),
    updateMyProfile: handle(async (req) => {
        await service.updateProfile(me(req), req.body);
        const karma = await appKarma(me(req));
        return { data: await service.getProfile(me(req), me(req), karma) };
    }),
    getKarma: handle(async (req) => ({ data: await appKarma(targetUser(req)) })),
    userPosts: handle(async (req) => ({
        data: await service.listUserPosts(targetUser(req), me(req), readPage(req.query)),
    })),
};
