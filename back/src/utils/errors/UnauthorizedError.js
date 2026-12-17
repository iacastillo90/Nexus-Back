/**
 * Error para peticiones sin credenciales válidas (401).
 * @extends Error
 */
class UnauthorizedError extends Error {
  constructor(message = 'No autorizado.') {
    super(message);
    this.name = 'UnauthorizedError';
    this.statusCode = 401;
  }
}

module.exports = UnauthorizedError;
