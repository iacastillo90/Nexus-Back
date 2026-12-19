'use strict';

/**
 * Quita tablas que ningún código usa:
 * - tags y post_tags: las etiquetas salen del texto (#etiqueta) al buscar.
 * - user_insights: era del servicio "Prism", que nunca tuvo ruta ni pantalla.
 * El down las vuelve a crear vacías.
 */
module.exports = {
  async up(queryInterface) {
    await queryInterface.dropTable('post_tags');
    await queryInterface.dropTable('tags');
    await queryInterface.dropTable('user_insights');
  },

  async down(queryInterface, Sequelize) {
    const timestamps = {
      created_at: { allowNull: false, type: Sequelize.DATE, defaultValue: Sequelize.literal('CURRENT_TIMESTAMP') },
      updated_at: {
        allowNull: false,
        type: Sequelize.DATE,
        defaultValue: Sequelize.literal('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'),
      },
    };
    await queryInterface.createTable('tags', {
      id: { allowNull: false, primaryKey: true, type: Sequelize.UUID },
      name: { type: Sequelize.STRING(50), allowNull: false, unique: true },
      ...timestamps,
    });
    await queryInterface.createTable('post_tags', {
      id: { allowNull: false, primaryKey: true, type: Sequelize.UUID },
      post_id: {
        type: Sequelize.UUID, allowNull: false,
        references: { model: 'posts', key: 'id' }, onUpdate: 'CASCADE', onDelete: 'CASCADE',
      },
      tag_id: {
        type: Sequelize.UUID, allowNull: false,
        references: { model: 'tags', key: 'id' }, onUpdate: 'CASCADE', onDelete: 'CASCADE',
      },
      ...timestamps,
    });
    await queryInterface.addIndex('post_tags', ['post_id', 'tag_id'], { unique: true });
    await queryInterface.createTable('user_insights', {
      id: { type: Sequelize.UUID, primaryKey: true, allowNull: false },
      user_id: {
        type: Sequelize.UUID, allowNull: false,
        references: { model: 'users', key: 'id' }, onUpdate: 'CASCADE', onDelete: 'CASCADE',
      },
      type: { type: Sequelize.ENUM('personality', 'habit', 'suggestion', 'prediction'), allowNull: false },
      content: { type: Sequelize.TEXT, allowNull: false },
      confidence: { type: Sequelize.FLOAT, allowNull: true, defaultValue: 0.8 },
      metadata: { type: Sequelize.JSON, allowNull: true },
      created_at: { type: Sequelize.DATE, allowNull: false },
      updated_at: { type: Sequelize.DATE, allowNull: false },
    });
    await queryInterface.addIndex('user_insights', ['user_id', 'type'], { name: 'idx_user_insights_user_type' });
    await queryInterface.addIndex('user_insights', ['created_at'], { name: 'idx_user_insights_created_at' });
  },
};
