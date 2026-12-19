'use strict';

/**
 * La tabla reports guardaba el estado como PENDING / RESOLVED / DISMISSED,
 * pero el modelo usa pending / reviewed / resolved, y "reviewed" no se podía
 * guardar. Se pasa la columna a los valores del modelo (DISMISSED = reviewed).
 */
const NEW = ['pending', 'reviewed', 'resolved'];
const OLD = ['PENDING', 'RESOLVED', 'DISMISSED'];

async function remap(queryInterface, Sequelize, values, mapping, defaultValue) {
  await queryInterface.changeColumn('reports', 'status', { type: Sequelize.STRING(20), allowNull: false });
  for (const [from, to] of mapping) {
    await queryInterface.sequelize.query('UPDATE reports SET status = ? WHERE BINARY status = ?', {
      replacements: [to, from],
    });
  }
  await queryInterface.changeColumn('reports', 'status', {
    type: Sequelize.ENUM(...values),
    allowNull: false,
    defaultValue,
  });
}

module.exports = {
  async up(queryInterface, Sequelize) {
    await remap(queryInterface, Sequelize, NEW, [
      ['PENDING', 'pending'], ['RESOLVED', 'resolved'], ['DISMISSED', 'reviewed'],
    ], 'pending');
  },

  async down(queryInterface, Sequelize) {
    await remap(queryInterface, Sequelize, OLD, [
      ['pending', 'PENDING'], ['resolved', 'RESOLVED'], ['reviewed', 'DISMISSED'],
    ], 'PENDING');
  },
};
