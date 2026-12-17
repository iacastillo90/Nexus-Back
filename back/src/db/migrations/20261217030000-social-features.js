'use strict';

/**
 * Funciones sociales que la app ya usa:
 * - comment_likes: "me gusta" en comentarios.
 * - conversation_participants.last_read_at: mensajes sin leer por chat.
 * - notifications.type: más tipos (me gusta en comentario, mensaje, sistema).
 * - posts.reality_layer y location_name: capas de realidad aumentada.
 */
module.exports = {
    async up(queryInterface, Sequelize) {
        await queryInterface.createTable('comment_likes', {
            id: { type: Sequelize.UUID, primaryKey: true, allowNull: false },
            user_id: {
                type: Sequelize.UUID, allowNull: false,
                references: { model: 'users', key: 'id' }, onDelete: 'CASCADE',
            },
            comment_id: {
                type: Sequelize.UUID, allowNull: false,
                references: { model: 'comments', key: 'id' }, onDelete: 'CASCADE',
            },
            created_at: { type: Sequelize.DATE, allowNull: false },
            updated_at: { type: Sequelize.DATE, allowNull: false },
        });
        await queryInterface.addIndex('comment_likes', ['user_id', 'comment_id'], { unique: true });
        await queryInterface.addIndex('comment_likes', ['comment_id']);

        await queryInterface.addColumn('conversation_participants', 'last_read_at', {
            type: Sequelize.DATE(3), allowNull: true,
        });
        // Milisegundos: dos mensajes en el mismo segundo deben quedar en orden.
        await queryInterface.changeColumn('messages', 'created_at', { type: Sequelize.DATE(3), allowNull: false });
        await queryInterface.addIndex('messages', ['conversation_id', 'created_at'], { name: 'messages_conversation_created' });

        await queryInterface.changeColumn('notifications', 'type', {
            type: Sequelize.ENUM('follow', 'like', 'comment', 'comment_like', 'message', 'system'),
            allowNull: false,
        });
        await queryInterface.addIndex('notifications', ['recipient_id', 'read'], { name: 'notifications_recipient_read' });

        await queryInterface.addColumn('posts', 'reality_layer', { type: Sequelize.STRING(32), allowNull: true });
        await queryInterface.addColumn('posts', 'location_name', { type: Sequelize.STRING(120), allowNull: true });
        await queryInterface.addIndex('posts', ['reality_layer'], { name: 'posts_reality_layer' });
    },

    async down(queryInterface, Sequelize) {
        await queryInterface.removeIndex('posts', 'posts_reality_layer');
        await queryInterface.removeColumn('posts', 'location_name');
        await queryInterface.removeColumn('posts', 'reality_layer');
        await queryInterface.removeIndex('notifications', 'notifications_recipient_read');
        await queryInterface.sequelize.query(
            "DELETE FROM notifications WHERE type NOT IN ('follow','like','comment')",
        );
        await queryInterface.changeColumn('notifications', 'type', {
            type: Sequelize.ENUM('follow', 'like', 'comment'),
            allowNull: false,
        });
        await queryInterface.removeIndex('messages', 'messages_conversation_created');
        await queryInterface.changeColumn('messages', 'created_at', { type: Sequelize.DATE, allowNull: false });
        await queryInterface.removeColumn('conversation_participants', 'last_read_at');
        await queryInterface.dropTable('comment_likes');
    },
};
