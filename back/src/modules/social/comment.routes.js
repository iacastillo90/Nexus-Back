const express = require('express');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { commentIdSchema } = require('../../middleware/validators/post.validator');
const social = require('./social.controller');

/** /api/v1/comments */
const router = express.Router();
router.use(authenticate);

router.delete('/:commentId', validate(commentIdSchema), social.deleteComment);
router.post('/:commentId/like', validate(commentIdSchema), social.likeComment);
router.delete('/:commentId/like', validate(commentIdSchema), social.unlikeComment);

module.exports = router;
