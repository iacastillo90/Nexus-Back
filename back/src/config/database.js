require('dotenv').config();

/**
 * Opciones de conexión a MySQL compartidas por la app y sequelize-cli.
 *
 * MySQL 8 autentica con caching_sha2_password. Sin TLS, la primera conexión
 * necesita la clave pública del servidor:
 * - DB_SSL=true: conecta por TLS (recomendado si la base está en otra máquina).
 * - DB_ALLOW_PUBLIC_KEY_RETRIEVAL=true: solo en una red privada (docker-compose, CI).
 */
function dialectOptions() {
    const options = {};
    if (process.env.DB_SSL === 'true') {
        options.ssl = { rejectUnauthorized: process.env.DB_SSL_REJECT_UNAUTHORIZED !== 'false' };
    }
    if (process.env.DB_ALLOW_PUBLIC_KEY_RETRIEVAL === 'true') {
        options.allowPublicKeyRetrieval = true;
    }
    return options;
}

const base = () => ({
    username: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    host: process.env.DB_HOST,
    port: process.env.DB_PORT || 3306,
    dialect: 'mysql',
    dialectOptions: dialectOptions()
});

module.exports = {
    development: {
        ...base(),
        database: process.env.DB_NAME,
        logging: (msg) => require('../utils/logger').debug(msg)
    },
    test: {
        ...base(),
        database: process.env.DB_NAME_TEST || 'nexus_test',
        logging: false
    },
    production: {
        ...base(),
        database: process.env.DB_NAME,
        logging: false,
        pool: {
            max: 5,
            min: 0,
            acquire: 30000,
            idle: 10000
        }
    },
    dialectOptions
};
