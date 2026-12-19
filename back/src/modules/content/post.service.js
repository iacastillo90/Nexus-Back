const postRepository = require('../../repositories/post.repository');
const cacheService = require('../../services/cache.service');
const searchService = require('../search/search.service');
const contentDNAService = require('../verification/contentDNA.service');
const logger = require('../../utils/logger');
const { ValidationError } = require('../../utils/errors');
const { visibleWhere } = require('./visibility');

/**
 * Crea un nuevo post e invalida cachés.
 * @param {string} authorId - ID del autor
 * @param {string} content - Contenido del post
 * @param {string} mediaUrl - URL multimedia opcional
 * @param {Object} location - { lat, lng } opcional
 * @param {Object} arMetadata - Metadata AR opcional
 * @param {string} [mediaPath] - Ruta local del archivo (para generar hash)
 * @param {Object} [options] - Opciones adicionales
 * @param {boolean} [options.checkDuplicate=true] - Verificar si media es duplicado
 * @returns {Promise<Object>} Post creado
 */
async function createPost(authorId, content, mediaUrl = null, location = null, arMetadata = null, mediaPath = null, options = {}) {
    const { checkDuplicate = true, mediaUrls = null, realityLayer = null, locationName = null, visibility = 'PUBLIC' } = options;
    try {
        if (!content) {
            throw new ValidationError('Content is required');
        }

        logger.info(`[PostService] Creating post for user ${authorId}`);

        // 1. Verificar si media es duplicado (si se solicitó)
        let duplicateInfo = null;
        if (mediaPath && checkDuplicate) {
            duplicateInfo = await contentDNAService.detectDuplicateMedia(mediaPath);

            if (duplicateInfo.isDuplicate) {
                logger.warn('[PostService] Duplicate media detected', {
                    authorId,
                    originalDna: duplicateInfo.originalDna
                });
            }
        }

        // 2. Generar Content DNA ANTES de guardar en DB
        const contentDNA = await contentDNAService.generateContentDNA({
            authorId,
            contentText: content,
            mediaPath,
            contentType: 'post'
        });

        let geolocation = null;
        if (location && location.lat && location.lng) {
            geolocation = { type: 'Point', coordinates: [location.lng, location.lat] }; // GeoJSON format: [lng, lat]
        }

        const post = await postRepository.create({
            userId: authorId,
            content,
            mediaUrls: mediaUrls && mediaUrls.length ? mediaUrls : (mediaUrl ? [mediaUrl] : null),
            visibility,
            realityLayer,
            locationName,
            geolocation,
            arMetadata,
            contentDna: contentDNA.dnaHash
        });

        // --- Cache Invalidation Strategy ---

        // 1. Invalidar feed del autor (si ve su propio perfil/feed)
        await cacheService.invalidate('posts:trending');

        // 4. Indexar en Redis para búsqueda semántica (Fire & Forget)
        // No esperamos a que termine para responder rápido al usuario
        searchService.indexPost(post).catch(err =>
            logger.error(`[PostService] Error indexing post ${post.id}: ${err.message}`)
        );

        // 5. Emitir evento en tiempo real para feed live
        // Solo las públicas se anuncian a todos los conectados.
        if (visibility === 'PUBLIC') {
            try {
                const { getIO } = require('../../config/socket');
                const io = getIO();
                io.to('feed').emit('feed:new_post', {
                    id: post.id,
                    content: post.content,
                    authorId: authorId,
                    createdAt: post.createdAt,
                    contentDna: contentDNA.dnaHash
                });
                logger.debug(`[PostService] Emitted feed:new_post for post ${post.id}`);
            } catch (socketError) {
                // Socket.IO no inicializado - no es crítico
                logger.debug(`[PostService] Could not emit feed event: ${socketError.message}`);
            }
        }

        // 6. Trigger Sentiment Analysis (Fire & Forget)
        const vibesService = require('../communications/vibes.service');
        vibesService.analyzePostSentiment(post.id).catch(err =>
            logger.error(`[PostService] Error triggering sentiment analysis: ${err.message}`)
        );

        // 7. Fetch the created post with user info for response
        const { Post, User } = require('../../models');
        const postWithUser = await Post.findByPk(post.id, {
            include: [{
                model: User,
                as: 'author',
                attributes: ['id', 'username', 'firstName', 'lastName', 'avatarUrl']
            }]
        });

        // 8. Format response with user info and engagement counters
        return {
            id: postWithUser.id,
            userId: postWithUser.userId,
            username: postWithUser.author.username,
            userAvatar: postWithUser.author.avatarUrl,
            firstName: postWithUser.author.firstName,
            lastName: postWithUser.author.lastName,
            content: postWithUser.content,
            mediaUrl: postWithUser.mediaUrl,
            visibility: postWithUser.visibility || 'PUBLIC',
            geolocation: postWithUser.geolocation,
            arMetadata: postWithUser.arMetadata,
            contentDna: contentDNA.dnaHash,
            verificationUrl: contentDNA.verificationUrl,
            isOriginal: !duplicateInfo?.isDuplicate,
            // Engagement counters (initially 0 for new posts)
            likesCount: 0,
            commentsCount: 0,
            sharesCount: 0,
            viewsCount: 0,
            // User interaction flags (false for author's own post)
            isLiked: false,
            isBookmarked: false,
            createdAt: postWithUser.createdAt,
            updatedAt: postWithUser.updatedAt,
            ...(duplicateInfo?.isDuplicate && {
                duplicateWarning: true,
                originalContent: duplicateInfo.matches[0]
            })
        };
    } catch (error) {
        logger.error(`[PostService] Error creating post: ${error.message}`);
        throw error;
    }
}

/**
 * Obtiene el feed de posts.
 * @param {number} page - Número de página
 * @param {number} limit - Posts por página
 * @returns {Promise<Object[]>} Lista de posts
 */
async function getFeed(limit = 20, offset = 0, viewerId = null) {
    try {
        return await postRepository.findAllPaginated(limit, offset, visibleWhere(viewerId));
    } catch (error) {
        logger.error(`[PostService] Error fetching feed: ${error.message}`);
        throw error;
    }
}

/**
 * Busca posts cercanos a una ubicación.
 * @param {number} lat - Latitud
 * @param {number} lng - Longitud
 * @param {number} radiusInMeters - Radio en metros
 * @returns {Promise<Object[]>} Posts cercanos
 */
async function getPostsByLocation(lat, lng, radiusInMeters = 1000, { layer = null, limit = 100, viewerId = null } = {}) {
    const { Post, User, sequelize } = require('../../models');
    const { Op } = require('sequelize');

    // Distancia real en metros sobre la esfera; POINT va como (lng, lat).
    const distance = sequelize.fn('ST_Distance_Sphere', sequelize.col('geolocation'), sequelize.fn('POINT', lng, lat));
    // Recuadro alrededor del punto: usa el índice idx_posts_geo antes de
    // calcular la distancia exacta.
    const dLat = radiusInMeters / 111320;
    const dLng = radiusInMeters / (111320 * Math.max(Math.cos((lat * Math.PI) / 180), 0.01));
    const box = [sequelize.where(sequelize.col('Post.geo_lat'), { [Op.between]: [lat - dLat, lat + dLat] })];
    if (lng - dLng >= -180 && lng + dLng <= 180) {
        box.push(sequelize.where(sequelize.col('Post.geo_lng'), { [Op.between]: [lng - dLng, lng + dLng] }));
    }
    const where = {
        [Op.and]: [
            { geolocation: { [Op.ne]: null } },
            ...box,
            sequelize.where(distance, { [Op.lte]: radiusInMeters }),
            ...(layer && layer !== 'all' ? [{ realityLayer: layer }] : []),
            visibleWhere(viewerId),
        ],
    };

    return Post.findAll({
        where,
        attributes: { include: [[distance, 'distance']] },
        include: [{ model: User, as: 'author', attributes: ['id', 'username', 'avatarUrl', 'karmaPoints'] }],
        order: [[distance, 'ASC']],
        limit: Math.min(limit, 100),
    });
}

module.exports = {
    createPost,
    getFeed,
    getPostsByLocation
};

