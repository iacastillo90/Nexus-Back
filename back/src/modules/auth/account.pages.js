/**
 * @fileoverview Páginas web mínimas para los enlaces que llegan por correo
 * (recuperar contraseña y verificar correo). Funcionan en cualquier navegador,
 * sin la app instalada. No usan scripts: formularios que se envían al servidor.
 * @module modules/auth/account.pages
 */
const express = require('express');
const userService = require('../users/userService');
const { authLimiter } = require('../../middleware/rateLimit');
const logger = require('../../utils/logger');
const { escape, send } = require('../../utils/webPage');

const router = express.Router();

const tokenOf = (req) => {
    const token = (req.body && req.body.token) || req.query.token;
    return typeof token === 'string' && token.length >= 10 && token.length <= 2000 ? token : null;
};

const resetForm = (token, error) => `
<h1>Nueva contraseña</h1>
<p>Elige una contraseña de al menos 8 caracteres.</p>
${error ? `<p class="error">${escape(error)}</p>` : ''}
<form method="post" action="/recover-password">
<input type="hidden" name="token" value="${escape(token)}">
<label for="p1">Nueva contraseña</label>
<input id="p1" name="newPassword" type="password" minlength="8" maxlength="128" autocomplete="new-password" required>
<label for="p2">Repítela</label>
<input id="p2" name="confirm" type="password" minlength="8" maxlength="128" autocomplete="new-password" required>
<button type="submit">Guardar contraseña</button>
</form>`;

const INVALID_LINK = '<h1>Enlace no válido</h1><p>Este enlace no es válido o ya venció. Pide uno nuevo desde la app, en «¿Olvidaste tu contraseña?».</p>';

router.get('/recover-password', (req, res) => {
    const token = tokenOf(req);
    if (!token) return send(res, 400, 'Enlace no válido', INVALID_LINK);
    return send(res, 200, 'Nueva contraseña', resetForm(token));
});

router.post('/recover-password', authLimiter, async (req, res) => {
    const token = tokenOf(req);
    if (!token) return send(res, 400, 'Enlace no válido', INVALID_LINK);
    const { newPassword, confirm } = req.body || {};
    if (typeof newPassword !== 'string' || newPassword.length < 8 || newPassword.length > 128) {
        return send(res, 400, 'Nueva contraseña', resetForm(token, 'La contraseña debe tener entre 8 y 128 caracteres.'));
    }
    if (newPassword !== confirm) {
        return send(res, 400, 'Nueva contraseña', resetForm(token, 'Las contraseñas no coinciden.'));
    }
    try {
        await userService.resetPassword(token, newPassword);
        return send(res, 200, 'Contraseña cambiada',
            '<h1>Listo</h1><p>Tu contraseña se cambió. Ya puedes volver a la app e iniciar sesión.</p>');
    } catch (error) {
        logger.warn(`[AccountPages] reset: ${error.message}`);
        return send(res, 400, 'Enlace no válido', INVALID_LINK);
    }
});

// El correo se verifica con un botón (POST): los antivirus de correo que
// abren los enlaces por adelantado no lo verifican sin que la persona lo pida.
router.get('/verify-email', (req, res) => {
    const token = tokenOf(req);
    if (!token) return send(res, 400, 'Enlace no válido', INVALID_LINK);
    return send(res, 200, 'Verificar correo', `
<h1>Verifica tu correo</h1>
<p>Confirma que este correo es tuyo para terminar de activar tu cuenta.</p>
<form method="post" action="/verify-email">
<input type="hidden" name="token" value="${escape(token)}">
<button type="submit">Verificar mi correo</button>
</form>`);
});

router.post('/verify-email', authLimiter, async (req, res) => {
    const token = tokenOf(req);
    if (!token) return send(res, 400, 'Enlace no válido', INVALID_LINK);
    try {
        await userService.verifyEmail(token);
        return send(res, 200, 'Correo verificado',
            '<h1>Correo verificado</h1><p>Gracias. Ya puedes volver a la app.</p>');
    } catch (error) {
        logger.warn(`[AccountPages] verify: ${error.message}`);
        return send(res, 400, 'Enlace no válido',
            '<h1>Enlace no válido</h1><p>Este enlace no es válido o ya venció. Puedes pedir otro desde la app.</p>');
    }
});

module.exports = router;
