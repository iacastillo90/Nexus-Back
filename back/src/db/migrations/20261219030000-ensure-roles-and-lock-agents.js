'use strict';

const { randomUUID, randomBytes } = require('crypto');

/**
 * 1. Crea los roles user, moderator y admin si faltan. Antes solo existían
 *    con los seeders, y producción solo corre migraciones: sin el rol "user"
 *    nadie podía registrarse.
 * 2. Las cuentas de los mentores (Dr.Luma, Prof.Nova, Kai) venían de un seeder
 *    con una contraseña escrita en el repositorio. Los mentores no las usan:
 *    si existen, quedan sin contraseña válida y desactivadas.
 */
const ROLES = [
  ['user', 'Usuario de Nexus'],
  ['moderator', 'Revisa reportes y modera contenido'],
  ['admin', 'Administra Nexus'],
];
const AGENT_IDS = [
  '11111111-1111-1111-1111-111111111111',
  '22222222-2222-2222-2222-222222222222',
  '33333333-3333-3333-3333-333333333333',
];

module.exports = {
  async up(queryInterface) {
    const { sequelize } = queryInterface;
    const existing = await sequelize.query('SELECT name FROM roles', { type: sequelize.QueryTypes.SELECT });
    const have = new Set(existing.map((r) => r.name.toLowerCase()));
    const now = new Date();
    const missing = ROLES.filter(([name]) => !have.has(name))
      .map(([name, description]) => ({ id: randomUUID(), name, description, created_at: now, updated_at: now }));
    if (missing.length) await queryInterface.bulkInsert('roles', missing);

    // Un hash que no corresponde a ninguna contraseña: no se puede entrar.
    const unusable = `!locked:${randomBytes(24).toString('hex')}`;
    await sequelize.query(
      'UPDATE users SET password_hash = ?, is_active = false WHERE id IN (?)',
      { replacements: [unusable, AGENT_IDS] },
    );
  },

  async down() {
    // Nada que deshacer: los roles pueden tener usuarios y las cuentas
    // bloqueadas no deben volver a abrirse con la contraseña publicada.
  },
};
