'use strict';

module.exports = {
  up: async (queryInterface, Sequelize) => {
    // Index for fast feed pagination
    await queryInterface.addIndex('posts', ['created_at', 'id'], {
      name: 'idx_posts_created_at_id'
    });

    // Index for fast user timeline
    await queryInterface.addIndex('posts', ['user_id', 'created_at'], {
      name: 'idx_posts_user_id_created_at'
    });

    // Nota: MySQL solo permite índices SPATIAL sobre columnas NOT NULL, y
    // `posts.geolocation` admite nulos (posts sin ubicación). El índice
    // espacial queda para cuando las ubicaciones vivan en su propia tabla.
  },

  down: async (queryInterface, Sequelize) => {
    await queryInterface.removeIndex('posts', 'idx_posts_created_at_id');
    await queryInterface.removeIndex('posts', 'idx_posts_user_id_created_at');
  }
};
