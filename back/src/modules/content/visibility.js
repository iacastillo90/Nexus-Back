/**
 * @fileoverview Quién puede ver una publicación.
 *
 * - PUBLIC: cualquiera con sesión.
 * - FOLLOWERS: el autor y quienes lo siguen.
 * - PRIVATE: solo el autor.
 * Las publicaciones de cuentas suspendidas no las ve nadie más que su autor.
 * @module modules/content/visibility
 */
const { Op } = require('sequelize');
const { sequelize, Follow, User } = require('../../models');

const SUSPENDED = '(SELECT id FROM users WHERE is_active = false)';

const VISIBILITIES = ['PUBLIC', 'FOLLOWERS', 'PRIVATE'];

/**
 * Condición `where` de Sequelize con las publicaciones que `viewerId` puede ver.
 * Sin espectador, solo las públicas.
 * @param {string|null} viewerId
 */
function visibleWhere(viewerId) {
    const active = { userId: { [Op.notIn]: sequelize.literal(SUSPENDED) } };
    if (!viewerId) return { [Op.and]: [{ visibility: 'PUBLIC' }, active] };
    const viewer = sequelize.escape(viewerId);
    return {
        [Op.or]: [
            { userId: viewerId },
            { [Op.and]: [active, { [Op.or]: visibleToOthers(viewer) }] },
        ],
    };
}

function visibleToOthers(viewer) {
    return [
        { visibility: 'PUBLIC' },
        {
            [Op.and]: [
                { visibility: 'FOLLOWERS' },
                { userId: { [Op.in]: sequelize.literal(`(SELECT following_id FROM follows WHERE follower_id = ${viewer})`) } },
            ],
        },
    ];
}

/**
 * ¿`viewerId` puede ver esta publicación?
 * @param {{ userId: string, visibility?: string }} post
 * @param {string|null} viewerId
 */
async function canView(post, viewerId) {
    if (viewerId && post.userId === viewerId) return true;
    const visibility = post.visibility || 'PUBLIC';
    if (visibility === 'PRIVATE') return false;
    if (visibility === 'FOLLOWERS') {
        if (!viewerId) return false;
        const follows = await Follow.count({ where: { followerId: viewerId, followingId: post.userId } });
        if (!follows) return false;
    }
    return (await User.count({ where: { id: post.userId, isActive: true } })) > 0;
}

module.exports = { VISIBILITIES, visibleWhere, canView };
