#!/usr/bin/env node
/**
 * Cambia el rol de una cuenta: user, moderator o admin.
 * Quien es moderator o admin ve el panel de moderación en la app.
 *
 *   npm run user:role -- correo@ejemplo.com admin
 *   docker compose run --rm nexus-api npm run user:role -- usuario moderator
 *
 * Se cierran sus sesiones: al volver a entrar en la app ya tiene el rol nuevo.
 */
const { Op } = require('sequelize');

const ROLES = ['user', 'moderator', 'admin'];

async function setRole(who, roleName, { User, Role, revoke }) {
    if (!who || !ROLES.includes(roleName)) {
        throw new Error(`Uso: npm run user:role -- <correo o usuario> <${ROLES.join('|')}>`);
    }
    const user = await User.findOne({ where: { [Op.or]: [{ email: who }, { username: who }] } });
    if (!user) throw new Error(`No existe una cuenta con el correo o usuario "${who}".`);
    const role = await Role.findOne({ where: { name: roleName } });
    if (!role) throw new Error(`No existe el rol "${roleName}". Corre las migraciones primero.`);
    await user.update({ roleId: role.id });
    // El rol viaja en el token de sesión: se cierran sus sesiones para que entre con el nuevo.
    await revoke(user.id);
    return { id: user.id, username: user.username, role: roleName };
}

if (require.main === module) {
    const [who, roleName] = process.argv.slice(2);
    const models = require('../src/models');
    const { revokeAllForUser } = require('../src/modules/auth/token.service');
    setRole(who, roleName, { User: models.User, Role: models.Role, revoke: revokeAllForUser })
        .then((r) => {
            console.log(`@${r.username} ahora es ${r.role}. Tiene que volver a entrar en la app.`);
        })
        .catch((err) => {
            console.error(err.message);
            process.exitCode = 1;
        })
        .finally(() => models.sequelize.close());
}

module.exports = { setRole, ROLES };
