'use strict';

/**
 * Sueños colectivos con lo que la app muestra: descripción, cupo de aportes,
 * etiquetas, vistas, "me gusta" y el orden de cada aporte.
 */
const likeTable = (Sequelize, target, targetTable) => ({
    id: { type: Sequelize.UUID, primaryKey: true, allowNull: false },
    user_id: {
        type: Sequelize.UUID, allowNull: false,
        references: { model: 'users', key: 'id' }, onDelete: 'CASCADE',
    },
    [target]: {
        type: Sequelize.UUID, allowNull: false,
        references: { model: targetTable, key: 'id' }, onDelete: 'CASCADE',
    },
    created_at: { type: Sequelize.DATE, allowNull: false },
    updated_at: { type: Sequelize.DATE, allowNull: false },
});

module.exports = {
    async up(queryInterface, Sequelize) {
        await queryInterface.addColumn('dreams', 'description', { type: Sequelize.TEXT, allowNull: true });
        await queryInterface.addColumn('dreams', 'max_contributions', {
            type: Sequelize.INTEGER, allowNull: false, defaultValue: 10,
        });
        await queryInterface.addColumn('dreams', 'contribution_count', {
            type: Sequelize.INTEGER, allowNull: false, defaultValue: 0,
        });
        await queryInterface.addColumn('dreams', 'tags', { type: Sequelize.JSON, allowNull: true });
        await queryInterface.addColumn('dreams', 'view_count', {
            type: Sequelize.INTEGER, allowNull: false, defaultValue: 0,
        });
        await queryInterface.addColumn('dreams', 'completed_at', { type: Sequelize.DATE, allowNull: true });
        await queryInterface.changeColumn('dreams', 'status', {
            type: Sequelize.ENUM('ACTIVE', 'COMPLETED', 'ARCHIVED'), allowNull: false, defaultValue: 'ACTIVE',
        });
        await queryInterface.addIndex('dreams', ['status', 'created_at'], { name: 'dreams_status_created' });

        // Aportes ya guardados: su número de orden y el contador del sueño.
        await queryInterface.addColumn('dream_contributions', 'position', {
            type: Sequelize.INTEGER, allowNull: false, defaultValue: 0,
        });
        await queryInterface.sequelize.query(`
            UPDATE dream_contributions dc
            JOIN (
                SELECT id, ROW_NUMBER() OVER (PARTITION BY dream_id ORDER BY created_at, id) AS n
                FROM dream_contributions
            ) ranked ON ranked.id = dc.id
            SET dc.position = ranked.n`);
        await queryInterface.sequelize.query(`
            UPDATE dreams d
            SET d.contribution_count = (SELECT COUNT(*) FROM dream_contributions dc WHERE dc.dream_id = d.id)`);
        await queryInterface.addIndex('dream_contributions', ['dream_id', 'position'], {
            name: 'dream_contributions_dream_position',
        });

        await queryInterface.createTable('dream_likes', likeTable(Sequelize, 'dream_id', 'dreams'));
        await queryInterface.addIndex('dream_likes', ['user_id', 'dream_id'], { unique: true });
        await queryInterface.addIndex('dream_likes', ['dream_id']);

        await queryInterface.createTable('dream_contribution_likes',
            likeTable(Sequelize, 'contribution_id', 'dream_contributions'));
        await queryInterface.addIndex('dream_contribution_likes', ['user_id', 'contribution_id'], { unique: true });
        await queryInterface.addIndex('dream_contribution_likes', ['contribution_id']);
    },

    async down(queryInterface, Sequelize) {
        await queryInterface.dropTable('dream_contribution_likes');
        await queryInterface.dropTable('dream_likes');
        // La clave foránea de dream_id necesita un índice propio antes de quitar el compuesto.
        const indexes = await queryInterface.showIndex('dream_contributions');
        const hasOwn = indexes.some((ix) => ix.fields.length === 1 && ix.fields[0].attribute === 'dream_id');
        if (!hasOwn) {
            await queryInterface.addIndex('dream_contributions', ['dream_id'], { name: 'dream_contributions_dream_id' });
        }
        await queryInterface.removeIndex('dream_contributions', 'dream_contributions_dream_position');
        await queryInterface.removeColumn('dream_contributions', 'position');
        await queryInterface.removeIndex('dreams', 'dreams_status_created');
        await queryInterface.sequelize.query("UPDATE dreams SET status = 'COMPLETED' WHERE status = 'ARCHIVED'");
        await queryInterface.changeColumn('dreams', 'status', {
            type: Sequelize.ENUM('ACTIVE', 'COMPLETED'), allowNull: false, defaultValue: 'ACTIVE',
        });
        for (const col of ['completed_at', 'view_count', 'tags', 'contribution_count', 'max_contributions', 'description']) {
            await queryInterface.removeColumn('dreams', col);
        }
    },
};
