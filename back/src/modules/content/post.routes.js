const express = require('express');
const postController = require('./post.controller');
const feedController = require('./feed.controller');
const social = require('../social/social.controller');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { pageQuery } = require('../../utils/pagination');
const v = require('../../middleware/validators/post.validator');

/**
 * @fileoverview Rutas de publicaciones (/api/v1/posts).
 * Las rutas fijas van antes de /:id para que no se lean como un id.
 */
const router = express.Router();
router.use(authenticate);

router.post('/', validate(v.createPostSchema), postController.createPost);
router.post('/geo', validate(v.createGeoPostSchema), postController.createGeoPost);
router.get('/feed', validate(pageQuery), feedController.getFeed);
router.get('/nearby', validate(v.nearbySchema), postController.getPostsNearby);
router.get('/bookmarks', validate(pageQuery), social.listBookmarks);

// Me gusta en comentarios (la app usa esta ruta y /comments/:id/like)
router.post('/comments/:commentId/like', validate(v.commentIdSchema), social.likeComment);
router.delete('/comments/:commentId/like', validate(v.commentIdSchema), social.unlikeComment);

router.get('/:id', validate(v.postIdSchema), postController.getPost);
router.delete('/:id', validate(v.postIdSchema), postController.deletePost);

router.post('/:id/like', validate(v.postIdSchema), social.likePost);
router.delete('/:id/like', validate(v.postIdSchema), social.unlikePost);
router.post('/:id/bookmark', validate(v.postIdSchema), social.bookmarkPost);
router.delete('/:id/bookmark', validate(v.postIdSchema), social.unbookmarkPost);

router.get('/:id/comments', validate(v.postIdSchema), validate(pageQuery), social.listComments);
router.post('/:id/comments', validate(v.commentSchema), social.addComment);

module.exports = router;
