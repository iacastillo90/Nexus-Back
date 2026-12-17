const express = require('express');
const userController = require('./user.controller');
const social = require('../social/social.controller');
const validate = require('../../middleware/validator');
const { authenticate } = require('../../middleware/auth');
const { pageQuery } = require('../../utils/pagination');
const {
    updateUserSchema, userIdParamSchema, userRefParamSchema, updateProfileSchema,
} = require('../../middleware/validators/user.validator');

/** /api/v1/users */
const router = express.Router();
router.use(authenticate);

// Perfil propio (antes de /:userId)
router.get('/me/profile', social.getProfile);
router.put('/me/profile', validate(updateProfileSchema), social.updateMyProfile);
router.get('/me/blocks', validate(pageQuery), social.listBlocked);

router.get('/:userId/profile', validate(userRefParamSchema), social.getProfile);
router.get('/:userId/karma', validate(userRefParamSchema), social.getKarma);
router.get('/:userId/posts', validate(userRefParamSchema), validate(pageQuery), social.userPosts);
router.get('/:userId/followers', validate(userRefParamSchema), validate(pageQuery), social.followers);
router.get('/:userId/following', validate(userRefParamSchema), validate(pageQuery), social.following);
router.post('/:userId/follow', validate(userIdParamSchema), social.follow);
router.delete('/:userId/follow', validate(userIdParamSchema), social.unfollow);
router.post('/:userId/block', validate(userIdParamSchema), social.blockUser);
router.delete('/:userId/block', validate(userIdParamSchema), social.unblockUser);

router.get('/:userId', validate(userIdParamSchema), userController.getUserById);
router.put('/:userId', validate(updateUserSchema), userController.updateUser);
router.delete('/:userId', validate(userIdParamSchema), userController.deleteUser);

module.exports = router;
