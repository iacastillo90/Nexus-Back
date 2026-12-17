'use strict';

// MySQL no admite índices SPATIAL sobre columnas que aceptan nulos, y
// `posts.geolocation` es opcional. En su lugar se guardan latitud y longitud
// como columnas generadas con un índice normal; "cerca de ti" filtra primero
// por un recuadro alrededor del punto y luego calcula la distancia real.
module.exports = {
  async up(queryInterface) {
    await queryInterface.sequelize.query(`
      ALTER TABLE posts
        ADD COLUMN geo_lat DOUBLE GENERATED ALWAYS AS (ST_Y(geolocation)) STORED,
        ADD COLUMN geo_lng DOUBLE GENERATED ALWAYS AS (ST_X(geolocation)) STORED,
        ADD INDEX idx_posts_geo (geo_lat, geo_lng)
    `);
  },

  async down(queryInterface) {
    await queryInterface.sequelize.query(`
      ALTER TABLE posts
        DROP INDEX idx_posts_geo,
        DROP COLUMN geo_lng,
        DROP COLUMN geo_lat
    `);
  },
};
