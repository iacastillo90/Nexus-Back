/**
 * @fileoverview Rutas de usuarios. El registro está en /auth/register.
 * @module modules/users/user.routes
 */
const express = require('express');
const userController = require('./user.controller');
const validate = require('../../middleware/validator');
const { authenticate } = require('../../middleware/auth');
const { updateUserSchema, userIdParamSchema } = require('../../middleware/validators/user.validator');

const router = express.Router();

router.get('/:userId', authenticate, validate(userIdParamSchema), userController.getUserById);
router.put('/:userId', authenticate, validate(updateUserSchema), userController.updateUser);
router.delete('/:userId', authenticate, validate(userIdParamSchema), userController.deleteUser);

module.exports = router;
