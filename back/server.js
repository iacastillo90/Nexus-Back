// Punto de entrada para `npm start`, Docker y PM2: delega en src/server.js.
process.env.NEXUS_START = '1';
require('./src/server');
