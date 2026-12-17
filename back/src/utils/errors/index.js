/**
 * @fileoverview Índice de errores personalizados.
 * @module utils/errors
 */

const ConflictError = require('./ConflictError');
const NotFoundError = require('./NotFoundError');
const ValidationError = require('./ValidationError');
const ExternalAPIError = require('./ExternalAPIError');
const RateLimitError = require('./RateLimitError');
const UnauthorizedError = require('./UnauthorizedError');
const ForbiddenError = require('./ForbiddenError');

module.exports = {
    ConflictError,
    NotFoundError,
    ValidationError,
    ExternalAPIError,
    RateLimitError,
    UnauthorizedError,
    ForbiddenError
};

