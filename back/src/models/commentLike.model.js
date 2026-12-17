const { DataTypes } = require('sequelize');

/** "Me gusta" de un usuario en un comentario. */
module.exports = (sequelize) => {
    const CommentLike = sequelize.define('CommentLike', {
        id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
        userId: { type: DataTypes.UUID, allowNull: false, field: 'user_id' },
        commentId: { type: DataTypes.UUID, allowNull: false, field: 'comment_id' },
    }, {
        tableName: 'comment_likes',
        timestamps: true,
        underscored: true,
    });

    CommentLike.associate = (models) => {
        CommentLike.belongsTo(models.User, { foreignKey: 'userId', as: 'user' });
        CommentLike.belongsTo(models.Comment, { foreignKey: 'commentId', as: 'comment' });
    };
    return CommentLike;
};
