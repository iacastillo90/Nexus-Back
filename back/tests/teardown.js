// Cierra las conexiones abiertas por cada archivo de test para que Jest termine.
afterAll(async () => {
  const cache = require.cache;
  const loaded = (p) => Object.keys(cache).some((k) => k.endsWith(p));
  if (loaded('src/config/redis.js')) {
    await require('../src/config/redis').closeRedisClient();
  }
  if (loaded('src/config/index.js')) {
    await require('../src/config').sequelize.close().catch(() => {});
  }
});
