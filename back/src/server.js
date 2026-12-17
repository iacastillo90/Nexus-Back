/**
 * @fileoverview Punto de entrada único del servidor.
 * Conecta la base de datos, prepara Redis y Socket.IO, y arranca HTTP.
 * Lo usan `npm start`, Docker y PM2.
 * @module server
 */
const http = require('http');
const app = require('./app');
const { config, testDbConnection, sequelize } = require('./config');
const logger = require('./utils/logger');
const { initVectorIndex, closeRedisClient } = require('./config/redis');
const { initSocketIO } = require('./config/socket');
const setupSocketHandlers = require('./socket');

const server = http.createServer(app);

async function start() {
  await testDbConnection();

  // Redis es opcional para arrancar: sin él se pierden caché, búsqueda
  // vectorial y el adapter multi-servidor de Socket.IO, pero la API responde.
  try {
    await initVectorIndex();
  } catch (error) {
    logger.warn(`[Server] Redis no disponible al iniciar: ${error.message}`);
  }

  const io = await initSocketIO(server);
  setupSocketHandlers(io);

  server.listen(config.PORT, () => {
    logger.info(`[Server] HTTP y Socket.IO escuchando en el puerto ${config.PORT}`);
  });
}

let shuttingDown = false;
async function shutdown(signal) {
  if (shuttingDown) return;
  shuttingDown = true;
  logger.info(`[Server] ${signal} recibido, cerrando...`);
  const force = setTimeout(() => process.exit(1), 10000);
  force.unref();
  server.close(async () => {
    try {
      await closeRedisClient();
      await sequelize.close();
    } finally {
      process.exit(0);
    }
  });
}

function registerProcessHandlers() {
  process.on('SIGTERM', () => shutdown('SIGTERM'));
  process.on('SIGINT', () => shutdown('SIGINT'));
  process.on('unhandledRejection', (reason) => {
    logger.error(`[Server] Promesa rechazada sin manejar: ${reason && reason.stack ? reason.stack : reason}`);
  });
  process.on('uncaughtException', (error) => {
    logger.error(`[Server] Excepción no capturada: ${error.stack}`);
    shutdown('uncaughtException');
  });
}

if (require.main === module || process.env.NEXUS_START === '1') {
  registerProcessHandlers();
  start().catch((error) => {
    logger.error(`[Server] Error al iniciar: ${error.message}`);
    process.exit(1);
  });
}

module.exports = { server, start };
