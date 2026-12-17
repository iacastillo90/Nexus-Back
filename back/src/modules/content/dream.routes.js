/**
 * @fileoverview Rutas de sueños colectivos.
 */
const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { pageQuery } = require('../../utils/pagination');
const dreamController = require('./dream.controller');

const router = express.Router();

const idParams = z.object({ id: z.string().uuid('Identificador no válido.') });

const listSchema = pageQuery.extend({
    query: pageQuery.shape.query.extend({ status: z.enum(['active', 'completed', 'archived']).optional() }),
});

const createSchema = z.object({
    body: z.object({
        title: z.string().trim().min(3, 'El título necesita al menos 3 caracteres.').max(120),
        description: z.string().trim().min(10, 'La descripción necesita al menos 10 caracteres.').max(1000).optional(),
        theme: z.string().trim().min(3).max(255).optional(),
        maxContributions: z.coerce.number().int().min(2).max(50).optional(),
        tags: z.array(z.string().trim().min(1).max(30)).max(5).optional(),
    }).refine((b) => b.description || b.theme, { message: 'Describe de qué trata el sueño.', path: ['description'] }),
});

const contributionSchema = z.object({
    params: idParams,
    body: z.object({ content: z.string().trim().min(1, 'Escribe tu aporte.').max(1000) }),
});

router.use(authenticate);

router.get('/', validate(listSchema), dreamController.listDreams);
router.post('/', validate(createSchema), dreamController.createDream);

router.post('/contributions/:contributionId/like',
    validate(z.object({ params: z.object({ contributionId: z.string().uuid('Identificador no válido.') }) })),
    dreamController.likeContribution);

router.get('/:id', validate(z.object({ params: idParams })), dreamController.getDream);
router.get('/:id/contributions', validate(pageQuery.extend({ params: idParams })), dreamController.listContributions);
router.post('/:id/contributions', validate(contributionSchema), dreamController.addContribution);
/** Ruta anterior, se mantiene para clientes viejos. */
router.post('/:id/contribute', validate(contributionSchema), dreamController.addContribution);
router.post('/:id/like', validate(z.object({ params: idParams })), dreamController.likeDream);
router.post('/:id/archive', validate(z.object({ params: idParams })), dreamController.archiveDream);

module.exports = router;
