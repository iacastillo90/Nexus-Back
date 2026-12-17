const { z } = require('zod');
const { config } = require('../../config');

/** Solo enlaces https; si Cloudinary está configurado, solo de nuestra cuenta. */
const mediaUrl = z.string().url().max(500).refine((url) => {
    try {
        const u = new URL(url);
        if (u.protocol !== 'https:') return false;
        const cloud = config.media.cloudName;
        return !cloud || (u.hostname === 'res.cloudinary.com' && u.pathname.startsWith(`/${cloud}/`));
    } catch {
        return false;
    }
}, { message: 'El archivo debe subirse con la app.' });

const location = z.object({
    lat: z.number().min(-90).max(90),
    lng: z.number().min(-180).max(180),
});

const createPostSchema = z.object({
    body: z.object({
        content: z.string().trim().min(1).max(5000),
        mediaUrl: mediaUrl.optional().nullable(),
        location: location.optional().nullable(),
        arMetadata: z.record(z.string(), z.unknown())
            .refine((v) => JSON.stringify(v).length <= 4000, { message: 'arMetadata demasiado grande.' })
            .optional()
            .nullable(),
    }),
});

const nearbySchema = z.object({
    query: z.object({
        lat: z.coerce.number().min(-90).max(90),
        lng: z.coerce.number().min(-180).max(180),
        radius: z.coerce.number().int().min(1).max(50000).optional(),
    }),
});

const postIdSchema = z.object({ params: z.object({ id: z.string().uuid() }) });

module.exports = { createPostSchema, nearbySchema, postIdSchema };
