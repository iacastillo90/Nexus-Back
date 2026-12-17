/**
 * @fileoverview Modelo de Participante de Conversación.
 * @module models/conversationParticipant
 */

/**
 * Define el modelo ConversationParticipant para la relación N:M entre Usuarios y Conversaciones.
 * @param {import('sequelize').Sequelize} sequelize - Instancia de Sequelize.
 * @param {import('sequelize').DataTypes} DataTypes - Tipos de datos de Sequelize.
 * @returns {import('sequelize').Model} Modelo ConversationParticipant.
 */
module.exports = (sequelize, DataTypes) => {
  const ConversationParticipant = sequelize.define(
    'ConversationParticipant',
    {
      id: {
        type: DataTypes.UUID,
        defaultValue: DataTypes.UUIDV4,
        primaryKey: true,
      },
      userId: {
        type: DataTypes.UUID,
        allowNull: false,
        field: 'user_id',
        references: { model: 'users', key: 'id' },
      },
      conversationId: {
        type: DataTypes.UUID,
        allowNull: false,
        field: 'conversation_id',
        references: { model: 'conversations', key: 'id' },
      },
      joinedAt: {
        type: DataTypes.DATE,
        field: 'joined_at',
        defaultValue: DataTypes.NOW,
      },
      lastReadAt: {
        type: DataTypes.DATE(3),
        allowNull: true,
        field: 'last_read_at',
      },
    },
    {
      tableName: 'conversation_participants',
      timestamps: true, // Útil para saber cuándo se unió
      underscored: true,
    },
  );

  ConversationParticipant.associate = (models) => {
    ConversationParticipant.belongsTo(models.User, { foreignKey: 'userId', as: 'user' });
    ConversationParticipant.belongsTo(models.Conversation, { foreignKey: 'conversationId', as: 'conversation' });
  };

  return ConversationParticipant;
};
