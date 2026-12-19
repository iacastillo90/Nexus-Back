const { Sequelize } = require('sequelize');
const logger = require('../utils/logger');
require('dotenv').config();

const { cleanEnv, str, port, num, url, bool } = require('envalid');

// Variables obligatorias en producción. En desarrollo y tests, `devDefault`
// permite arrancar sin servicios externos configurados.
const env = cleanEnv(process.env, {
  NODE_ENV: str({ choices: ['development', 'test', 'production'], default: 'development' }),
  PORT: port({ default: 3000 }),
  DB_HOST: str({ default: 'localhost' }),
  DB_PORT: num({ default: 3306 }),
  DB_USER: str({ devDefault: 'root' }),
  DB_PASSWORD: str({ devDefault: '' }),
  DB_NAME: str({ devDefault: 'nexus_db' }),
  REDIS_URL: str({ default: 'redis://localhost:6379' }),
  LOG_LEVEL: str({ default: 'info' }),
  GRAPH_WORKER_TIMEOUT: num({ default: 30000 }),
  MAX_GRAPH_WORKERS: num({ default: 4 }),
  JWT_SECRET: str({ devDefault: 'dev-only-insecure-secret-change-me' }),
  // Token de acceso corto; la sesión se mantiene con el token de refresco.
  JWT_EXPIRES_IN: str({ default: '15m' }),
  REFRESH_TOKEN_TTL_DAYS: num({ default: 30 }),
  REVENUECAT_WEBHOOK_AUTH: str({ default: '' }),
  OPENAI_API_KEY: str({ default: '' }),
  ELEVENLABS_API_KEY: str({ default: '' }),
  GEMINI_API_KEY: str({ default: '' }),
  // Modelos de texto. gemini-pro ya no existe; elige el que tengas habilitado.
  GEMINI_TEXT_MODEL: str({ default: 'gemini-2.5-flash' }),
  OPENAI_TEXT_MODEL: str({ default: 'gpt-4o-mini' }),
  CLOUDINARY_CLOUD_NAME: str({ default: '' }),
  CLOUDINARY_API_KEY: str({ default: '' }),
  CLOUDINARY_API_SECRET: str({ default: '' }),
  MEDIA_MAX_BYTES: num({ default: 50 * 1024 * 1024 }),
  PINECONE_API_KEY: str({ default: '' }),
  PINECONE_INDEX: str({ default: 'nexus-ai-memory' }),
  SMTP_HOST: str({ default: 'smtp.sendgrid.net' }),
  SMTP_PORT: num({ default: 587 }),
  SMTP_USER: str({ default: 'apikey' }),
  SMTP_PASS: str({ default: '' }),
  MAIL_FROM: str({ devDefault: '"Nexus" <noreply@localhost>' }),
  // Obligatoria en producción: los enlaces de correo y los compartidos apuntan aquí.
  APP_PUBLIC_URL: url({ devDefault: 'http://localhost:3000' }),
  // Enlaces que abren la app (App Links / Universal Links).
  MOBILE_APP_ID: str({ default: 'com.nexus.app' }),
  // Huellas SHA-256 del certificado de firma de Android, separadas por coma.
  ANDROID_CERT_SHA256: str({ default: '' }),
  APPLE_TEAM_ID: str({ default: '' }),
  ANDROID_STORE_URL: str({ default: '' }),
  IOS_STORE_URL: str({ default: '' }),
  AI_PROVIDER: str({ default: 'openai' }),
  AI_AUDIO_PROVIDER: str({ default: 'openai' }),
  // Orígenes web permitidos, separados por coma. La app móvil no usa CORS.
  CORS_ORIGIN: str({ default: 'http://localhost:3000' }),
  // Saltos de proxy de confianza (1 detrás de Nginx) para leer la IP real.
  TRUST_PROXY: num({ default: 0 }),
  // Peticiones por IP cada 15 minutos (general y en login/registro/recuperación)
  RATE_LIMIT_MAX: num({ default: 300 }),
  AUTH_RATE_LIMIT_MAX: num({ default: 20 }),
  // Firma las huellas de contenido (Content DNA). Obligatorio en producción.
  CONTENT_DNA_SECRET: str({ devDefault: 'dev-only-content-dna-secret' }),
  // Páginas legales (/legal/*): quién opera el servicio y cómo contactarlo.
  LEGAL_NAME: str({ default: '' }),
  // RUT y domicilio del responsable (Ley 19.496 y Ley 19.628/21.719 piden identificarlo).
  LEGAL_TAX_ID: str({ default: '' }),
  LEGAL_ADDRESS: str({ default: '' }),
  SUPPORT_EMAIL: str({ default: '' }),
  LEGAL_MIN_AGE: num({ default: 16 }),
  // Mientras sea false, las páginas legales muestran que son un borrador.
  LEGAL_REVIEWED: bool({ default: false }),
  // Días que se guardan las copias de la base (igual que KEEP_DAYS en deploy/backup.sh).
  BACKUP_KEEP_DAYS: num({ default: 14 }),
  AUDIO_CACHE_DIR: str({ default: '' }),
  UPLOAD_DIR: str({ default: '' }),
});

if (env.SUPPORT_EMAIL && !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(env.SUPPORT_EMAIL)) {
  throw new Error('SUPPORT_EMAIL no es un correo válido.');
}

if (env.NODE_ENV === 'production' && env.JWT_SECRET.length < 32) {
  throw new Error('JWT_SECRET debe tener al menos 32 caracteres en producción.');
}

/**
 * Configuración centralizada de la aplicación.
 */
const config = {
  PORT: env.PORT,
  db: {
    host: env.DB_HOST,
    port: env.DB_PORT,
    user: env.DB_USER,
    password: env.DB_PASSWORD,
    name: env.DB_NAME,
  },
  logLevel: env.LOG_LEVEL,
  workers: {
    graph: {
      timeout: env.GRAPH_WORKER_TIMEOUT,
      maxConcurrent: env.MAX_GRAPH_WORKERS
    }
  },
  jwt: {
    secret: env.JWT_SECRET,
    expiresIn: env.JWT_EXPIRES_IN,
    refreshTtlDays: env.REFRESH_TOKEN_TTL_DAYS,
  },
  payments: {
    revenuecatAuth: env.REVENUECAT_WEBHOOK_AUTH,
  },
  ai: {
    openaiKey: env.OPENAI_API_KEY,
    elevenlabsKey: env.ELEVENLABS_API_KEY,
    geminiKey: env.GEMINI_API_KEY,
    geminiTextModel: env.GEMINI_TEXT_MODEL,
    openaiTextModel: env.OPENAI_TEXT_MODEL,
    provider: env.AI_PROVIDER,
    audioProvider: env.AI_AUDIO_PROVIDER,
  },
  legal: {
    name: env.LEGAL_NAME,
    taxId: env.LEGAL_TAX_ID,
    address: env.LEGAL_ADDRESS,
    supportEmail: env.SUPPORT_EMAIL,
    minAge: env.LEGAL_MIN_AGE,
    reviewed: env.LEGAL_REVIEWED,
    backupDays: env.BACKUP_KEEP_DAYS,
  },
  mobile: {
    appId: env.MOBILE_APP_ID,
    androidCertSha256: env.ANDROID_CERT_SHA256.split(',').map((s) => s.trim()).filter(Boolean),
    appleTeamId: env.APPLE_TEAM_ID,
    androidStoreUrl: env.ANDROID_STORE_URL,
    iosStoreUrl: env.IOS_STORE_URL,
  },
  media: {
    cloudName: env.CLOUDINARY_CLOUD_NAME,
    apiKey: env.CLOUDINARY_API_KEY,
    apiSecret: env.CLOUDINARY_API_SECRET,
    maxBytes: env.MEDIA_MAX_BYTES,
  },
  corsOrigins: env.CORS_ORIGIN.split(',').map((o) => o.trim()).filter(Boolean),
  trustProxy: env.TRUST_PROXY,
  rateLimit: { max: env.RATE_LIMIT_MAX, authMax: env.AUTH_RATE_LIMIT_MAX },
  isDevelopment: env.NODE_ENV !== 'production'
};

/**
 * Instancia global de Sequelize.
 */
const sequelize = new Sequelize(
  config.db.name,
  config.db.user,
  config.db.password,
  {
    host: config.db.host,
    dialect: 'mysql',
    port: config.db.port,
    dialectOptions: require('./database').dialectOptions(),
    pool: { max: 10, min: 0, acquire: 30000, idle: 10000 },
    logging: (msg) => logger.debug(`[Sequelize] ${msg}`),
  },
);

/**
 * Prueba la conexión con la base de datos.
 */
const testDbConnection = async () => {
  try {
    await sequelize.authenticate();
    logger.info(`[DB] Conexión a '${config.db.name}' establecida exitosamente.`);
  } catch (error) {
    logger.error(`[DB] Error al conectar a la base de datos: ${error.message}`);
    process.exit(1);
  }
};

module.exports = {
  env,
  config,
  sequelize,
  testDbConnection,
};
