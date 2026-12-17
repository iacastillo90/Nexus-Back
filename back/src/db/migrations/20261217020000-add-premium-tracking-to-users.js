'use strict';

/**
 * Seguimiento de la suscripción que informa RevenueCat:
 * - premium_expires_at: hasta cuándo tiene acceso pagado.
 * - premium_event_at: hora del último evento aplicado (descarta eventos viejos
 *   que lleguen fuera de orden).
 */
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.addColumn('users', 'premium_expires_at', {
      type: Sequelize.DATE,
      allowNull: true,
    });
    await queryInterface.addColumn('users', 'premium_event_at', {
      type: Sequelize.DATE,
      allowNull: true,
    });
  },

  async down(queryInterface) {
    await queryInterface.removeColumn('users', 'premium_event_at');
    await queryInterface.removeColumn('users', 'premium_expires_at');
  },
};
