/**
 * @fileoverview Controlador HTTP de usuarios.
 * @module modules/users/user.controller
 */
const userService = require('./userService');

const isSelfOrAdmin = (req, userId) => req.user.id === userId || req.user.role === 'admin';

/** GET /users/:userId. Datos públicos, o completos si es el propio usuario o un admin. */
async function getUserById(req, res, next) {
    try {
        const { userId } = req.params;
        const user = await userService.getUserById(userId, { isSelf: isSelfOrAdmin(req, userId) });
        res.status(200).json(user);
    } catch (error) {
        next(error);
    }
}

/** PUT /users/:userId. Solo el propio usuario o un admin, y solo campos de perfil. */
async function updateUser(req, res, next) {
    try {
        const { userId } = req.params;
        if (!isSelfOrAdmin(req, userId)) {
            return res.status(403).json({ message: 'No autorizado para actualizar este perfil.' });
        }
        // Un admin no conoce la contraseña de la persona; el propio usuario sí.
        const updatedUser = await userService.updateUser(userId, req.body, {
            requirePasswordForEmail: req.user.id === userId,
        });
        res.status(200).json(updatedUser);
    } catch (error) {
        next(error);
    }
}

/** DELETE /users/:userId. Solo el propio usuario o un admin. */
async function deleteUser(req, res, next) {
    try {
        const { userId } = req.params;
        if (!isSelfOrAdmin(req, userId)) {
            return res.status(403).json({ message: 'No autorizado para eliminar esta cuenta.' });
        }
        const deletedRows = await userService.deleteUser(userId);
        if (deletedRows === 0) {
            return res.status(404).json({ message: 'Usuario no encontrado.' });
        }
        res.status(200).json({ message: 'Usuario eliminado exitosamente.' });
    } catch (error) {
        next(error);
    }
}

module.exports = {
    getUserById,
    updateUser,
    deleteUser,
};
