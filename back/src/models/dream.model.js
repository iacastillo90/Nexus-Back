/**
 * @fileoverview Modelo de Dream (Sueño Colectivo).
 * @module models/dream
 */
const { DataTypes, Model } = require('sequelize');

module.exports = (sequelize) => {
    const Dream = sequelize.define(
        'Dream',
        {
            id: {
                type: DataTypes.UUID,
                defaultValue: DataTypes.UUIDV4,
                primaryKey: true,
                allowNull: false,
            },
            title: {
                type: DataTypes.STRING,
                allowNull: false,
            },
            theme: {
                type: DataTypes.STRING,
                allowNull: false,
                comment: 'Theme or prompt for the dream (e.g., "Cyberpunk City")',
            },
            currentState: {
                type: DataTypes.JSON,
                allowNull: true,
                field: 'current_state',
                comment: 'Current AI-generated state (text, image url, etc.)',
            },
            description: { type: DataTypes.TEXT, allowNull: true },
            maxContributions: {
                type: DataTypes.INTEGER, allowNull: false, defaultValue: 10, field: 'max_contributions',
            },
            contributionCount: {
                type: DataTypes.INTEGER, allowNull: false, defaultValue: 0, field: 'contribution_count',
            },
            tags: { type: DataTypes.JSON, allowNull: true },
            viewCount: { type: DataTypes.INTEGER, allowNull: false, defaultValue: 0, field: 'view_count' },
            completedAt: { type: DataTypes.DATE, allowNull: true, field: 'completed_at' },
            status: {
                type: DataTypes.ENUM('ACTIVE', 'COMPLETED', 'ARCHIVED'),
                defaultValue: 'ACTIVE',
                allowNull: false,
            },
            createdBy: {
                type: DataTypes.UUID,
                allowNull: false,
                field: 'created_by',
            },
        },
        {
            tableName: 'dreams',
            timestamps: true,
            underscored: true,
        }
    );

    Dream.associate = (models) => {
        Dream.belongsTo(models.User, {
            foreignKey: 'createdBy',
            as: 'creator',
        });
        Dream.hasMany(models.DreamContribution, {
            foreignKey: 'dreamId',
            as: 'contributions',
        });
        Dream.hasMany(models.DreamLike, { foreignKey: 'dreamId', as: 'likes' });
    };

    return Dream;
};

