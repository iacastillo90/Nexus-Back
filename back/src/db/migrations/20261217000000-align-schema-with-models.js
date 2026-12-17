'use strict';

/**
 * Alinea el esquema con los modelos: columnas que los modelos usan y
 * ninguna migración creaba (avatar, karma y premium de usuarios) y la
 * tabla user_insights.
 */
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.addColumn('users', 'avatar_url', {
      type: Sequelize.STRING(500),
      allowNull: true,
    });
    await queryInterface.addColumn('users', 'karma_points', {
      type: Sequelize.INTEGER,
      allowNull: false,
      defaultValue: 0,
    });
    await queryInterface.addColumn('users', 'is_premium', {
      type: Sequelize.BOOLEAN,
      allowNull: false,
      defaultValue: false,
    });

    await queryInterface.createTable('user_insights', {
      id: { type: Sequelize.UUID, primaryKey: true, allowNull: false },
      user_id: {
        type: Sequelize.UUID,
        allowNull: false,
        references: { model: 'users', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'CASCADE',
      },
      type: {
        type: Sequelize.ENUM('personality', 'habit', 'suggestion', 'prediction'),
        allowNull: false,
      },
      content: { type: Sequelize.TEXT, allowNull: false },
      confidence: { type: Sequelize.FLOAT, allowNull: true, defaultValue: 0.8 },
      metadata: { type: Sequelize.JSON, allowNull: true },
      created_at: { type: Sequelize.DATE, allowNull: false },
      updated_at: { type: Sequelize.DATE, allowNull: false },
    });
    await queryInterface.addIndex('user_insights', ['user_id', 'type'], {
      name: 'idx_user_insights_user_type',
    });
    await queryInterface.addIndex('user_insights', ['created_at'], {
      name: 'idx_user_insights_created_at',
    });
  },

  async down(queryInterface) {
    await queryInterface.dropTable('user_insights');
    await queryInterface.removeColumn('users', 'is_premium');
    await queryInterface.removeColumn('users', 'karma_points');
    await queryInterface.removeColumn('users', 'avatar_url');
  },
};
