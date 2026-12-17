// Entorno común para todos los tests: valores seguros por defecto que la CI
// o un `.env.test` pueden sobrescribir.
process.env.NODE_ENV = 'test';
process.env.LOG_LEVEL = process.env.LOG_LEVEL || 'error';
process.env.JWT_SECRET = process.env.JWT_SECRET || 'test-secret-test-secret-test-secret-123';
