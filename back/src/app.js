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

// Archivos estáticos
const publicDir = path.join(__dirname, '..', 'public');
app.use('/public', express.static(publicDir));

// Log de cada petición sin query string (puede llevar tokens)
app.use((req, res, next) => {
  logger.info(`[Request] ${req.method} ${req.path}`);
  next();
});

app.use('/api/v1', apiLimiter);

// Páginas de los enlaces del correo (recuperar contraseña, verificar correo)
app.use(require('./modules/auth/account.pages'));
app.use(require('./modules/share/share.pages'));

// --- Rutas de la Aplicación ---

// Estado del servicio para el monitoreo: 200 si la base de datos y Redis
// responden, 503 si alguno falla. No expone detalles de los errores.
const withTimeout = (promise, ms) => Promise.race([
  promise,
  new Promise((_, reject) => setTimeout(() => reject(new Error('timeout')), ms)),
]);

app.get('/api/v1/health', async (req, res) => {
  const { sequelize } = require('./models');
  const { getRedisClient } = require('./config/redis');
  const check = async (fn) => {
    try {
      await withTimeout(fn(), 2000);
      return 'ok';
    } catch {
      return 'error';
    }
  };
  const [database, redis] = await Promise.all([
    check(() => sequelize.authenticate()),
    check(async () => (await getRedisClient()).ping()),
  ]);
  const ok = database === 'ok' && redis === 'ok';
  res.set('Cache-Control', 'no-store');
  res.status(ok ? 200 : 503).json({ status: ok ? 'ok' : 'degraded', database, redis });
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
