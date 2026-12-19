/**
 * @fileoverview Publicaciones: crear, ver, borrar, cercanas y por capa.
 * Todas las respuestas usan { success, data } con la forma que lee la app.
 */
const postService = require('./post.service');
const { Post } = require('../../models');
const { NotFoundError, ForbiddenError } = require('../../utils/errors');
const { presentPost, presentPosts, authorInclude } = require('../social/presenter');
const cacheService = require('../../services/cache.service');
const { hideBlocked } = require('../social/moderation.service');
const { canView } = require('./visibility');
const audioService = require('../communications/audio.service');

async function createPost(req, res, next) {
    try {
        const { content, mediaUrl, mediaUrls, location, arMetadata, realityLayer, locationName, visibility } = req.body;
        const post = await postService.createPost(req.user.id, content, mediaUrl, location, arMetadata, null, {
            mediaUrls, realityLayer, locationName, visibility,
        });
        const full = await Post.findByPk(post.id, { include: [authorInclude()] });
        res.status(201).json({ success: true, data: await presentPost(full, req.user.id) });
    } catch (error) {
        next(error);
    }
}

/** POST /posts/geo — forma que usa la pantalla de capas. */
async function createGeoPost(req, res, next) {
    try {
        const { content, realityLayer, latitude, longitude, locationName, mediaUrls, visibility } = req.body;
        const post = await postService.createPost(req.user.id, content, null, { lat: latitude, lng: longitude }, null, null, {
            mediaUrls, realityLayer, locationName, visibility,
        });
        const full = await Post.findByPk(post.id, { include: [authorInclude()] });
        res.status(201).json({ success: true, data: toGeo(await presentPost(full, req.user.id)) });
    } catch (error) {
        next(error);
    }
}

async function getPost(req, res, next) {
    try {
        const post = await Post.findByPk(req.params.id, { include: [authorInclude()] });
        if (!post || !(await canView(post, req.user.id)) || !(await hideBlocked(req.user.id, [post])).length) {
            throw new NotFoundError('Publicación no encontrada.');
        }
        res.json({ success: true, data: await presentPost(post, req.user.id) });
    } catch (error) {
        next(error);
    }
}

async function deletePost(req, res, next) {
    try {
        const post = await Post.findByPk(req.params.id, { attributes: ['id', 'userId'] });
        if (!post) throw new NotFoundError('Publicación no encontrada.');
        if (post.userId !== req.user.id && req.user.role !== 'admin') {
            throw new ForbiddenError('Solo puedes borrar tus publicaciones.');
        }
        await post.destroy();
        await cacheService.invalidate('posts:trending');
        await audioService.deletePostAudio(post.id);
        res.status(204).send();
    } catch (error) {
        next(error);
    }
}

function toGeo(p, distance) {
    return {
        id: p.id,
        authorId: p.userId,
        authorName: p.username || '',
        authorAvatar: p.userAvatar,
        content: p.content,
        mediaUrls: p.mediaUrls,
        realityLayer: p.realityLayer || 'social',
        latitude: p.location ? p.location.lat : 0,
        longitude: p.location ? p.location.lng : 0,
        locationName: p.locationName,
        createdAt: p.createdAt,
        likeCount: p.likesCount,
        commentCount: p.commentsCount,
        isLiked: p.isLiked,
        contentDNA: p.contentDNA || null,
        distance: distance !== undefined ? Math.round(Number(distance)) : null,
    };
}

async function nearby(req, res, { layer = null, geo = false } = {}) {
    const lat = Number(req.query.lat);
    const lng = Number(req.query.lng);
    const radius = Number(req.query.radius) || 1000;
    const posts = await hideBlocked(req.user.id, await postService.getPostsByLocation(lat, lng, radius, { layer, viewerId: req.user.id }));
    const presented = await presentPosts(posts, req.user.id);
    const data = geo
        ? presented.map((p, i) => toGeo(p, posts[i].get('distance')))
        : presented.map((p, i) => ({ ...p, distance: Math.round(Number(posts[i].get('distance'))) }));
    res.json({ success: true, data });
}

async function getPostsNearby(req, res, next) {
    try {
        await nearby(req, res);
    } catch (error) {
        next(error);
    }
}

/** GET /layers/:layerId/posts/nearby */
async function getLayerPostsNearby(req, res, next) {
    try {
        await nearby(req, res, { layer: req.params.layerId, geo: true });
    } catch (error) {
        next(error);
    }
}

module.exports = { createPost, createGeoPost, getPost, deletePost, getPostsNearby, getLayerPostsNearby, toGeo };
