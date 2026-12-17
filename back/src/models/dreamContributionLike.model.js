const { DataTypes } = require('sequelize');

/** "Me gusta" de un usuario en un aporte a un sueño. */
module.exports = (sequelize) => {
    const DreamContributionLike = sequelize.define('DreamContributionLike', {
        id: { type: DataTypes.UUID, defaultValue: DataTypes.UUIDV4, primaryKey: true },
        userId: { type: DataTypes.UUID, allowNull: false, field: 'user_id' },
        contributionId: { type: DataTypes.UUID, allowNull: false, field: 'contribution_id' },
    }, {
        tableName: 'dream_contribution_likes',
        timestamps: true,
        underscored: true,
    });

    DreamContributionLike.associate = (models) => {
        DreamContributionLike.belongsTo(models.User, { foreignKey: 'userId', as: 'user' });
        DreamContributionLike.belongsTo(models.DreamContribution, { foreignKey: 'contributionId', as: 'contribution' });
    };
    return DreamContributionLike;
};
