const { DataTypes } = require('sequelize');

/** "Me gusta" de un usuario en un sueño colectivo. */
module.exports = (sequelize) => {
    const DreamLike = sequelize.define('DreamLike', {
        id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
        userId: { type: DataTypes.UUID, allowNull: false, field: 'user_id' },
        dreamId: { type: DataTypes.UUID, allowNull: false, field: 'dream_id' },
    }, {
        tableName: 'dream_likes',
        timestamps: true,
        underscored: true,
    });

    DreamLike.associate = (models) => {
        DreamLike.belongsTo(models.User, { foreignKey: 'userId', as: 'user' });
        DreamLike.belongsTo(models.Dream, { foreignKey: 'dreamId', as: 'dream' });
    };
    return DreamLike;
};
