const express = require('express');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { layerNearbySchema, LAYERS } = require('../../middleware/validators/post.validator');
const postController = require('../content/post.controller');

/** /api/v1/layers — capas de realidad aumentada. */
const router = express.Router();
router.use(authenticate);

router.get('/', (req, res) => {
    res.json({ success: true, data: ['all', ...LAYERS] });
});
router.get('/:layerId/posts/nearby', validate(layerNearbySchema), postController.getLayerPostsNearby);

module.exports = router;
