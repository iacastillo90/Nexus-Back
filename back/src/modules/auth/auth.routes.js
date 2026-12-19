/**
 * @fileoverview Rutas de autenticación y sesión.
 * @module modules/auth/auth.routes
 */
const express = require('express');
const authController = require('./auth.controller');
const validate = require('../../middleware/validator');
const { authenticate } = require('../../middleware/auth');
const { authLimiter } = require('../../middleware/rateLimit');
const v = require('../../middleware/validators/user.validator');

const router = express.Router();

// Públicas, con límite estricto por IP
router.post('/register', authLimiter, validate(v.createUserSchema), authController.register);
router.post('/login', authLimiter, validate(v.loginUserSchema), authController.login);
router.post('/refresh', authLimiter, validate(v.refreshSchema), authController.refresh);
router.post('/recover-password', authLimiter, validate(v.recoverPasswordSchema), authController.recoverPassword);
router.post('/reset-password', authLimiter, validate(v.resetPasswordSchema), authController.resetPassword);
router.post('/verify-email', authLimiter, validate(v.tokenBodySchema), authController.verifyEmail);

// Con sesión
router.get('/me', authenticate, authController.me);
router.post('/accept-terms', authenticate, validate(v.acceptTermsSchema), authController.acceptTerms);
router.post('/logout', validate(v.logoutSchema), authController.logout);
router.post('/logout-all', authenticate, authController.logoutAll);
router.post('/change-password', authenticate, authLimiter, validate(v.changePasswordSchema), authController.changePassword);
router.post('/resend-verification', authenticate, authLimiter, authController.resendVerification);

module.exports = router;
