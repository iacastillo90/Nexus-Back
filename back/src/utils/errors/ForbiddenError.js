/**
 * Error para acciones que el usuario no tiene permitido hacer (403).
 * @extends Error
 */
class ForbiddenError extends Error {
  constructor(message = 'No tienes permiso para esta acción.') {
    super(message);
    this.name = 'ForbiddenError';
    this.statusCode = 403;
  }
}

module.exports = ForbiddenError;
