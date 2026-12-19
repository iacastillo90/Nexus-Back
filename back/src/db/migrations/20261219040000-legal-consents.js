'use strict';

/**
 * Guarda la prueba de los consentimientos:
 * - qué versión de los términos aceptó cada persona y cuándo;
 * - cuándo autorizó el uso de su voz (dato biométrico) para clonarla.
 * Las cuentas existentes quedan sin versión: la app les pedirá aceptar.
 */
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.addColumn('users', 'terms_version', { type: Sequelize.STRING(20), allowNull: true });
    await queryInterface.addColumn('users', 'terms_accepted_at', { type: Sequelize.DATE, allowNull: true });
    await queryInterface.addColumn('voice_profiles', 'consent_at', { type: Sequelize.DATE, allowNull: true });
  },

  async down(queryInterface) {
    await queryInterface.removeColumn('voice_profiles', 'consent_at');
    await queryInterface.removeColumn('users', 'terms_accepted_at');
    await queryInterface.removeColumn('users', 'terms_version');
  },
};
