/**
 * Error lanzado cuando fallan las validaciones de datos.
 * @class ValidationError
 * @extends {Error}
 */
class ValidationError extends Error {
    /**
     * @param {string} message
     * @param {Array<{field: string, message: string}>} [details]
     */
    constructor(message, details) {
        super(message);
        this.name = 'ValidationError';
        this.statusCode = 400;
        if (details) this.details = details;
    }
}

module.exports = ValidationError;
