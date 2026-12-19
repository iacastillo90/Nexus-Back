const postService = require('./post.service');
const feedService = require('./feed.service');
const { presentPosts } = require('../social/presenter');
const { readPage } = require('../../utils/pagination');
const { hideBlocked } = require('../social/moderation.service');

/** GET /posts/feed y /feed — recientes, con offset/limit o page/limit. */
async function getFeed(req, res, next) {
    try {
        const { limit, offset } = readPage(req.query);
        const posts = await hideBlocked(req.user.id, await postService.getFeed(limit, offset, req.user.id));
        res.json({ success: true, data: await presentPosts(posts, req.user.id), meta: { limit, offset } });
    } catch (error) {
        next(error);
    }
}

/** GET /feed/neuro — ordenado por afinidad de tono. */
async function getNeuroFeed(req, res, next) {
    try {
        const { limit, offset } = readPage(req.query);
        const page = Math.floor(offset / limit) + 1;
        const posts = await hideBlocked(req.user.id, await feedService.getNeuroFeed(req.user.id, page, limit));
        const presented = await presentPosts(posts, req.user.id);
        res.json({
            success: true,
            data: presented.map((p, i) => ({ ...p, neuroScore: posts[i].neuroScore })),
            meta: { limit, offset },
        });
    } catch (error) {
        next(error);
    }
}

module.exports = { getFeed, getNeuroFeed };
