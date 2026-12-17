/**
 * Token de acceso para tests, firmado igual que en la app.
 * Acepta la misma firma que jwt.sign para reemplazarlo sin cambiar los tests.
 */
const { signAccessToken } = require('../../src/modules/auth/token.service');

function signTestToken(payload) {
    return signAccessToken({ role: 'user', ...payload });
}

module.exports = { signTestToken };
