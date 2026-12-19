const { Sequelize } = require('sequelize');
const { User, Role, RefreshToken, sequelize } = require('../../src/models');
const ensureRoles = require('../../src/db/migrations/20261219030000-ensure-roles-and-lock-agents');
const { setRole } = require('../../scripts/set-role');
const { revokeAllForUser, issueSession } = require('../../src/modules/auth/token.service');

describe('Comando para cambiar el rol de una cuenta', () => {
    let user;

    beforeAll(async () => {
        // Otras suites vacían la tabla de roles; la migración los vuelve a crear.
        await ensureRoles.up(sequelize.getQueryInterface(), Sequelize);
        const tag = `${Date.now()}${Math.floor(Math.random() * 1000)}`;
        const role = await Role.findOne({ where: { name: 'user' } });
        user = await User.create({
            username: `rol_${tag}`, email: `rol_${tag}@example.com`, passwordHash: 'x', roleId: role.id,
        });
    });

    afterAll(async () => {
        await User.destroy({ where: { id: user.id }, force: true });
    });

    it('creates the three roles once, however many times the migration runs', async () => {
        await ensureRoles.up(sequelize.getQueryInterface(), Sequelize);
        const names = (await Role.findAll({ attributes: ['name'] })).map((r) => r.name);
        expect(names).toEqual(expect.arrayContaining(['user', 'moderator', 'admin']));
        for (const name of ['user', 'moderator', 'admin']) {
            expect(names.filter((n) => n === name)).toHaveLength(1);
        }
    });

    it('promotes by email or username and closes the sessions', async () => {
        await issueSession({ id: user.id, username: user.username, role: 'user' });
        expect(await RefreshToken.count({ where: { userId: user.id, revokedAt: null } })).toBeGreaterThan(0);

        const out = await setRole(user.email, 'admin', { User, Role, revoke: revokeAllForUser });
        expect(out).toMatchObject({ id: user.id, role: 'admin' });
        const admin = await Role.findOne({ where: { name: 'admin' } });
        expect((await User.findByPk(user.id)).roleId).toBe(admin.id);
        expect(await RefreshToken.count({ where: { userId: user.id, revokedAt: null } })).toBe(0);

        await setRole(user.username, 'moderator', { User, Role, revoke: revokeAllForUser });
        const mod = await Role.findOne({ where: { name: 'moderator' } });
        expect((await User.findByPk(user.id)).roleId).toBe(mod.id);
    });

    it('rejects unknown roles and accounts', async () => {
        const deps = { User, Role, revoke: revokeAllForUser };
        await expect(setRole(user.email, 'root', deps)).rejects.toThrow(/Uso/);
        await expect(setRole('nadie@example.com', 'admin', deps)).rejects.toThrow(/No existe una cuenta/);
    });
});
