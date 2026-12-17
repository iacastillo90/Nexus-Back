/**
 * @fileoverview Configuración de Express: seguridad, parsers, rutas y errores.
 * @module app
 */
const path = require('path');
const express = require('express');
const helmet = require('helmet');
const cors = require('cors');

const logger = require('./utils/logger');
const { config } = require('./config');
const mainRouter = require('./routes');
const { errorHandler } = require('./middleware/errorHandler');
const { apiLimiter } = require('./middleware/rateLimit');

const app = express();

// Detrás de Nginx: confiar en N saltos para leer la IP real (límites por IP).
if (config.trustProxy > 0) {
  app.set('trust proxy', config.trustProxy);
}

// Cabeceras de seguridad. La API no sirve HTML, así que la CSP puede ser estricta.
app.use(helmet());

// CORS: solo orígenes web conocidos. La app móvil no envía Origin.
app.use(
  cors({
    origin(origin, callback) {
      if (!origin || config.corsOrigins.includes(origin)) return callback(null, true);
      return callback(null, false);
    },
    credentials: true,
  })
);

app.use(express.json({ limit: '100kb' }));
app.use(express.urlencoded({ extended: true, limit: '100kb' }));

// Archivos estáticos (deep links)
const publicDir = path.join(__dirname, '..', 'public');
app.use('/public', express.static(publicDir));
app.use('/.well-known', express.static(path.join(publicDir, '.well-known')));

// Log de cada petición sin query string (puede llevar tokens)
app.use((req, res, next) => {
  logger.info(`[Request] ${req.method} ${req.path}`);
  next();
});

app.use('/api/v1', apiLimiter);

// Páginas de los enlaces del correo (recuperar contraseña, verificar correo)
app.use(require('./modules/auth/account.pages'));

// --- Rutas de la Aplicación ---

// Endpoint de Health Check (para saber si la API está viva)
app.get('/api/v1/health', (req, res) => {
  res.status(200).json({
    status: 'ok',
    message: 'Nexus-Back API is alive and kicking! 🚀',
  });
});

app.use('/api/v1', mainRouter);

// --- Manejo de Errores ---

// Middleware para manejar 404 (Rutas no encontradas)
app.use((req, res) => {
  res.status(404).json({
    error: 'Not Found',
    message: `La ruta ${req.path} no existe.`,
  });
});

app.use(errorHandler);

module.exports = app;
