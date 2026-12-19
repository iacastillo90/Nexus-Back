/**
 * @fileoverview Controlador HTTP de autenticación.
 * Respuestas de login y registro: { user, token, refreshToken }.
 * @module modules/auth/auth.controller
 */
const userService = require('../users/userService');
const tokenService = require('./token.service');
const logger = require('../../utils/logger');

const RECOVERY_MESSAGE = 'Si el correo existe, te enviamos un enlace para recuperar la contraseña.';

async function register(req, res, next) {
    try {
        const result = await userService.registerUser(req.body);
        res.status(201).json({ message: 'Usuario creado exitosamente.', ...result });
    } catch (error) {
        next(error);
    }
}

async function login(req, res, next) {
    try {
        const result = await userService.loginUser(req.body);
        res.status(200).json({ message: 'Login exitoso.', ...result });
    } catch (error) {
        next(error);
    }
}

async function refresh(req, res, next) {
    try {
        const { token, refreshToken, user } = await tokenService.rotateRefreshToken(req.body.refreshToken);
        res.status(200).json({ token, refreshToken, user: userService.toUserDTO(user, true) });
    } catch (error) {
        next(error);
    }
}

async function logout(req, res, next) {
    try {
        await tokenService.revokeSession(req.body.refreshToken);
        res.status(200).json({ message: 'Sesión cerrada.' });
    } catch (error) {
        next(error);
    }
}

async function logoutAll(req, res, next) {
    try {
        await tokenService.revokeAllForUser(req.user.id);
        res.status(200).json({ message: 'Se cerraron todas las sesiones.' });
    } catch (error) {
        next(error);
    }
}

async function me(req, res, next) {
    try {
        res.status(200).json(await userService.getUserById(req.user.id, { isSelf: true }));
    } catch (error) {
        next(error);
    }
}

/** POST /auth/accept-terms — acepta la versión vigente de los términos. */
async function acceptTerms(req, res, next) {
    try {
        res.status(200).json(await userService.acceptTerms(req.user.id, req.body.version));
    } catch (error) {
        next(error);
    }
}

async function changePassword(req, res, next) {
    try {
        await userService.changePassword(req.user.id, req.body);
        res.status(200).json({ message: 'Contraseña actualizada. Vuelve a iniciar sesión en tus otros dispositivos.' });
    } catch (error) {
        next(error);
    }
}

async function recoverPassword(req, res) {
    try {
        await userService.requestPasswordRecovery(req.body.email);
    } catch (error) {
        // Mismo mensaje pase lo que pase, para no revelar qué correos existen.
        logger.error(`[AuthController] recoverPassword: ${error.message}`);
    }
    res.status(200).json({ message: RECOVERY_MESSAGE });
}

async function resetPassword(req, res, next) {
    try {
        await userService.resetPassword(req.body.token, req.body.newPassword);
        res.status(200).json({ message: 'La contraseña se cambió correctamente.' });
    } catch (error) {
        next(error);
    }
}

async function verifyEmail(req, res, next) {
    try {
        await userService.verifyEmail(req.body.token);
        res.status(200).json({ message: 'Correo verificado.' });
    } catch (error) {
        next(error);
    }
}

async function resendVerification(req, res, next) {
    try {
        await userService.resendVerification(req.user.id);
        res.status(200).json({ message: 'Si tu correo no estaba verificado, te enviamos un enlace nuevo.' });
    } catch (error) {
        next(error);
    }
}

module.exports = {
    register,
    acceptTerms,
    login,
    refresh,
    logout,
    logoutAll,
    me,
    changePassword,
    recoverPassword,
    resetPassword,
    verifyEmail,
    resendVerification,
};
