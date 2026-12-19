/**
 * @fileoverview Lógica de negocio de usuarios y sesiones.
 * @module modules/users/userService
 */
const bcrypt = require('bcrypt');
const userRepository = require('../../repositories/userRepository');
const roleRepository = require('../../repositories/roleRepository');
const tokenService = require('../auth/token.service');
const accountCleanup = require('../../services/accountCleanup.service');
const { TERMS_VERSION } = require('../legal/legal.version');
const logger = require('../../utils/logger');
const {
    ConflictError,
    NotFoundError,
    UnauthorizedError,
    ForbiddenError,
    ValidationError,
} = require('../../utils/errors');

const SALT_ROUNDS = 12;
// Hash fijo para comparar cuando el correo no existe: el login tarda lo mismo
// exista o no la cuenta, así no se puede averiguar qué correos están registrados.
const DUMMY_HASH = bcrypt.hashSync('nexus-dummy-password', 10);

const PUBLIC_FIELDS = ['id', 'username', 'firstName', 'lastName', 'avatarUrl', 'karmaPoints', 'isPremium', 'createdAt'];
const PRIVATE_FIELDS = [...PUBLIC_FIELDS, 'email', 'isVerified', 'emailVerifiedAt', 'echoEnabled', 'echoPlan', 'premiumExpiresAt', 'lastLoginAt'];

/**
 * Datos de un usuario que se pueden mostrar.
 * @param {Object} user - Instancia o JSON del usuario.
 * @param {boolean} isSelf - true para el propio usuario o un admin (incluye correo y plan).
 */
function toUserDTO(user, isSelf = false) {
    const data = typeof user.toJSON === 'function' ? user.toJSON() : user;
    const fields = isSelf ? PRIVATE_FIELDS : PUBLIC_FIELDS;
    const dto = {};
    for (const field of fields) {
        if (data[field] !== undefined) dto[field] = data[field];
    }
    if (isSelf) {
        dto.role = typeof data.role === 'string' ? data.role : data.role?.name || 'user';
        // false: los términos cambiaron desde que los aceptó; la app los pide de nuevo.
        dto.termsAccepted = data.termsVersion === TERMS_VERSION;
        dto.termsVersionCurrent = TERMS_VERSION;
    }
    return dto;
}

async function sendVerification(user) {
    try {
        const mailerService = require('../auth/mailer.service');
        const token = tokenService.signPurposeToken('verification', user, '24h');
        await mailerService.sendVerificationEmail(user.email, token);
    } catch (error) {
        // El registro no falla si el correo no sale; se puede pedir de nuevo.
        logger.error(`[UserService] No se pudo enviar la verificación: ${error.message}`);
    }
}

/**
 * Registra un usuario, envía el correo de verificación y abre su sesión.
 * @returns {Promise<{user: Object, token: string, refreshToken: string}>}
 * @throws {ConflictError} Si el email o username ya están en uso.
 */
async function registerUser({ email, username, password, firstName, lastName }) {
    // La validación ya exigió acceptTerms: true; aquí queda la constancia.
    const existingUser = await userRepository.findByEmailOrUsername({ email, username });
    if (existingUser) {
        const field = existingUser.email === email ? 'Email' : 'Username';
        throw new ConflictError(`${field} está en uso.`);
    }

    const defaultRole = await roleRepository.findByName('user');
    if (!defaultRole) {
        throw new NotFoundError("Rol por defecto 'user' no encontrado.");
    }

    const created = await userRepository.createUser({
        email,
        username,
        passwordHash: await bcrypt.hash(password, SALT_ROUNDS),
        roleId: defaultRole.id,
        firstName: firstName || null,
        lastName: lastName || null,
        termsVersion: TERMS_VERSION,
        termsAcceptedAt: new Date(),
    });

    await sendVerification(created);

    const user = { ...created.toJSON(), role: defaultRole.name };
    const session = await tokenService.issueSession(user);
    logger.info(`[UserService] Usuario registrado: ${created.id}`);
    return { user: toUserDTO(user, true), ...session };
}

/**
 * Inicia sesión.
 * @throws {UnauthorizedError} Credenciales inválidas (mismo mensaje exista o no el correo).
 * @throws {ForbiddenError} Cuenta desactivada.
 */
async function loginUser({ email, password }) {
    const user = await userRepository.findByEmailOrUsername({ email });
    const isPasswordValid = await bcrypt.compare(password, user ? user.passwordHash : DUMMY_HASH);
    if (!user || !isPasswordValid) {
        throw new UnauthorizedError('Credenciales inválidas.');
    }
    if (user.isActive === false) {
        throw new ForbiddenError('La cuenta está desactivada.');
    }

    await userRepository.update(user.id, { lastLoginAt: new Date() });
    const session = await tokenService.issueSession(user);
    return { user: toUserDTO(user, true), ...session };
}

/**
 * Obtiene un usuario. Con `isSelf` incluye datos privados.
 * @throws {NotFoundError}
 */
async function getUserById(userId, { isSelf = false } = {}) {
    const user = await userRepository.findById(userId);
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    return toUserDTO(user, isSelf);
}

/**
 * Actualiza el perfil. Solo acepta los campos que ya filtró el validador.
 * Cambiar el correo lo deja sin verificar y envía una verificación nueva.
 * @throws {NotFoundError|ConflictError}
 */
async function updateUser(userId, updateData, { requirePasswordForEmail = false } = {}) {
    const user = await userRepository.findById(userId);
    if (!user) throw new NotFoundError('Usuario no encontrado.');

    const { currentPassword, ...changes } = updateData;
    const emailChanged = changes.email && changes.email !== user.email;
    if (emailChanged && requirePasswordForEmail) {
        const { User } = require('../../models');
        const withHash = await User.unscoped().findByPk(userId, { attributes: ['passwordHash'] });
        if (!currentPassword || !(await bcrypt.compare(currentPassword, withHash.passwordHash))) {
            throw new ValidationError('Para cambiar el correo, escribe tu contraseña actual.');
        }
    }
    const usernameChanged = changes.username && changes.username !== user.username;

    if (emailChanged || usernameChanged) {
        const existingUser = await userRepository.findByEmailOrUsername({
            email: emailChanged ? changes.email : undefined,
            username: usernameChanged ? changes.username : undefined,
        });
        if (existingUser && existingUser.id !== userId) {
            throw new ConflictError('Email o username ya están en uso.');
        }
    }
    if (emailChanged) {
        changes.isVerified = false;
        changes.emailVerifiedAt = null;
    }

    await userRepository.update(userId, changes);
    const updated = await userRepository.findById(userId);
    if (emailChanged) await sendVerification(updated);
    return toUserDTO(updated, true);
}

/**
 * Cambia la contraseña pidiendo la actual, y cierra las demás sesiones.
 * @throws {ValidationError} Si la contraseña actual no coincide.
 */
async function changePassword(userId, { currentPassword, newPassword }) {
    const { User } = require('../../models');
    const user = await User.unscoped().findByPk(userId);
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    if (!(await bcrypt.compare(currentPassword, user.passwordHash))) {
        // 400 y no 401: la sesión es válida, lo que falla es el dato del formulario.
        throw new ValidationError('La contraseña actual no es correcta.');
    }
    await userRepository.update(userId, { passwordHash: await bcrypt.hash(newPassword, SALT_ROUNDS) });
    await tokenService.revokeAllForUser(userId);
}

/**
 * Cambia la contraseña con un enlace de recuperación (un solo uso).
 * @throws {UnauthorizedError} Si el enlace venció, ya se usó o no es válido.
 */
async function resetPassword(token, newPassword) {
    const { User } = require('../../models');
    let decoded;
    try {
        decoded = tokenService.verifyPurposeToken('recovery', token);
    } catch {
        throw new UnauthorizedError('El enlace no es válido o ya venció.');
    }
    const user = await User.unscoped().findByPk(decoded.id);
    if (!user || decoded.pwf !== tokenService.passwordFingerprint(user.passwordHash)) {
        throw new UnauthorizedError('El enlace no es válido o ya venció.');
    }
    await userRepository.update(user.id, { passwordHash: await bcrypt.hash(newPassword, SALT_ROUNDS) });
    await tokenService.revokeAllForUser(user.id);
}

/**
 * Envía el enlace de recuperación si la cuenta existe. No revela si existe.
 */
async function requestPasswordRecovery(email) {
    const user = await userRepository.findByEmailOrUsername({ email });
    if (!user || user.isActive === false) return;
    const mailerService = require('../auth/mailer.service');
    const token = tokenService.signPurposeToken('recovery', user, '15m');
    try {
        await mailerService.sendPasswordRecoveryEmail(user.email, token);
    } catch (error) {
        // Misma respuesta exista o no la cuenta: el fallo solo queda en el registro.
        logger.error(`[UserService] No se pudo enviar la recuperación: ${error.message}`);
    }
}

/**
 * Marca el correo como verificado. El token debe ser del correo actual.
 * @throws {UnauthorizedError}
 */
async function verifyEmail(token) {
    let decoded;
    try {
        decoded = tokenService.verifyPurposeToken('verification', token);
    } catch {
        throw new UnauthorizedError('El enlace no es válido o ya venció.');
    }
    const user = await userRepository.findById(decoded.id);
    if (!user || user.email !== decoded.email) {
        throw new UnauthorizedError('El enlace no es válido o ya venció.');
    }
    if (!user.isVerified) {
        await userRepository.update(user.id, { isVerified: true, emailVerifiedAt: new Date() });
    }
}

/**
 * Registra que la persona aceptó la versión vigente de los términos.
 * @param {string} version - La que la app mostró; debe ser la vigente.
 */
async function acceptTerms(userId, version) {
    if (version !== TERMS_VERSION) {
        throw new ValidationError('Los términos cambiaron. Vuelve a abrirlos y acéptalos de nuevo.');
    }
    const { User } = require('../../models');
    await User.update({ termsVersion: TERMS_VERSION, termsAcceptedAt: new Date() }, { where: { id: userId } });
    return getUserById(userId, { isSelf: true });
}

/** Reenvía la verificación al usuario con sesión. */
async function resendVerification(userId) {
    const user = await userRepository.findById(userId);
    if (!user) throw new NotFoundError('Usuario no encontrado.');
    if (!user.isVerified) await sendVerification(user);
}

/**
 * Elimina al usuario y todos sus datos: en la base (las tablas borran en
 * cascada), sus sesiones y lo guardado en servicios externos.
 * @returns {Promise<number>} Filas eliminadas.
 */
async function deleteUser(userId) {
    const plan = await accountCleanup.collect(userId);
    const deleted = await userRepository.deleteUser(userId);
    if (deleted > 0) {
        await tokenService.revokeAllForUser(userId);
        await require('../auth/accessBlock').block(userId);
        await accountCleanup.run(plan);
    }
    return deleted;
}

module.exports = {
    toUserDTO,
    registerUser,
    loginUser,
    getUserById,
    updateUser,
    changePassword,
    resetPassword,
    requestPasswordRecovery,
    verifyEmail,
    resendVerification,
    deleteUser,
    acceptTerms,
};
