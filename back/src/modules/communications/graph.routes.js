const express = require('express');
const { z } = require('zod');
const graphController = require('./graph.controller');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');

/**
 * @fileoverview Grafo social y métricas. Requiere sesión y los parámetros
 * tienen tope: construir el grafo es costoso y muestra quién sigue a quién.
 * @module routes/graphRoutes
 */
const router = express.Router();
router.use(authenticate);

const networkSchema = z.object({
    query: z.object({
        limit: z.coerce.number().int().min(1).max(500).optional(),
        minInfluence: z.coerce.number().min(0).max(1).optional(),
        community: z.coerce.number().int().min(0).optional(),
    }),
});

const neighborhoodSchema = z.object({
    params: z.object({ userId: z.string().uuid('Identificador no válido.') }),
    query: z.object({ depth: z.coerce.number().int().min(1).max(2).optional() }),
});

const influencersSchema = z.object({
    query: z.object({ limit: z.coerce.number().int().min(1).max(50).optional() }),
});

/** GET /api/v1/graph/network — grafo de hasta 500 cuentas activas. */
router.get('/network', validate(networkSchema), graphController.getNetworkGraph);

/** GET /api/v1/graph/user/:userId/neighborhood — conexiones hasta 2 niveles. */
router.get('/user/:userId/neighborhood', validate(neighborhoodSchema), graphController.getUserNeighborhood);

/** GET /api/v1/graph/influencers — las cuentas más influyentes (hasta 50). */
router.get('/influencers', validate(influencersSchema), graphController.getInfluentialUsers);

module.exports = router;
