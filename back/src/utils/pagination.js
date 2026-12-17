/**
 * Paginación común: acepta `offset`+`limit` (lo que usa la app) o `page`+`limit`.
 */
const { z } = require('zod');

const MAX_LIMIT = 50;

const pageQuery = z.object({
    query: z.object({
        offset: z.coerce.number().int().min(0).max(10000).optional(),
        page: z.coerce.number().int().min(1).max(500).optional(),
        limit: z.coerce.number().int().min(1).max(MAX_LIMIT).optional(),
    }).passthrough(),
});

/** @returns {{ limit: number, offset: number }} */
function readPage(query = {}, defaultLimit = 20) {
    const limit = Math.min(Math.max(parseInt(query.limit, 10) || defaultLimit, 1), MAX_LIMIT);
    let offset = parseInt(query.offset, 10);
    if (!Number.isFinite(offset) || offset < 0) {
        const page = Math.max(parseInt(query.page, 10) || 1, 1);
        offset = (page - 1) * limit;
    }
    return { limit, offset: Math.min(offset, 10000) };
}

module.exports = { pageQuery, readPage, MAX_LIMIT };
