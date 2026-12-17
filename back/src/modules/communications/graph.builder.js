const { User, Follow } = require('../../models');

/**
 * Construye la estructura base del grafo (nodos y aristas) desde la base de datos.
 * @param {number} limit - Límite de usuarios a obtener
 * @returns {Promise<Object>} { nodes, edges }
 */
async function buildGraphFromDB(limit = 100) {
    const logger = require('../../utils/logger');
    logger.info(`[GraphBuilder] Starting graph build with limit ${limit}`);

    try {
        // Solo cuentas activas, y solo los follows entre ellas: antes se
        // leían todos los follows de la base en cada construcción.
        const users = await User.findAll({
            attributes: ['id', 'username'],
            where: { isActive: true },
            order: [['createdAt', 'ASC']],
            limit,
            raw: true,
        });

        if (!users || users.length === 0) {
            logger.warn('[GraphBuilder] No users found to build graph');
            return { nodes: [], edges: [] };
        }

        const ids = users.map((u) => u.id);
        const [follows, followerCounts, followingCounts] = await Promise.all([
            Follow.findAll({
                attributes: ['followerId', 'followingId'],
                where: { followerId: ids, followingId: ids },
                raw: true,
            }),
            Follow.count({ where: { followingId: ids }, group: ['followingId'] }),
            Follow.count({ where: { followerId: ids }, group: ['followerId'] }),
        ]);
        const countMap = (rows, key) => new Map(rows.map((r) => [r[key], Number(r.count)]));
        const followers = countMap(followerCounts, 'followingId');
        const following = countMap(followingCounts, 'followerId');

        // Construir grafo básico
        const nodes = users.map(user => ({
            id: user.id,
            label: user.username,
            metadata: {
                followers: followers.get(user.id) || 0,
                following: following.get(user.id) || 0
            }
        }));

        const edges = follows.map(follow => ({
            source: follow.followerId,
            target: follow.followingId,
            weight: 1,
            type: 'follow'
        }));

        logger.info(`[GraphBuilder] Graph built successfully: ${nodes.length} nodes, ${edges.length} edges`);
        return { nodes, edges };

    } catch (error) {
        logger.error(`[GraphBuilder] Failed to build graph: ${error.message}`, { stack: error.stack });
        throw new Error('Graph generation failed');
    }
}

module.exports = { buildGraphFromDB };

