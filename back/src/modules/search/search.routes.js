/**
 * @fileoverview Búsqueda de personas, publicaciones y etiquetas.
 */
const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { pageQuery } = require('../../utils/pagination');
const controller = require('./search.controller');

const router = express.Router();

const searchSchema = pageQuery.extend({
    query: pageQuery.shape.query.extend({
        q: z.string().trim().min(1, 'Escribe algo para buscar.').max(100),
        type: z.enum(['all', 'user', 'post', 'tag']).optional(),
    }),
});

const trendingSchema = z.object({
    query: z.object({ limit: z.coerce.number().int().min(1).max(30).optional() }).passthrough(),
});

router.use(authenticate);

/** GET /api/v1/search?q=&type=all|user|post|tag&offset=&limit= */
router.get('/', validate(searchSchema), controller.search);

/** GET /api/v1/search/trending-tags — etiquetas más usadas de la última semana. */
router.get('/trending-tags', validate(trendingSchema), controller.trendingTags);

module.exports = router;
