const http = require('http');
const { Server } = require('socket.io');
const Client = require('socket.io-client');
const { signTestToken } = require('../helpers/auth');
const app = require('../../src/app');
const { initSocketIO } = require('../../src/config/socket');
const setupSocketHandlers = require('../../src/socket');

// Mock Redis
jest.mock('../../src/config/redis', () => {
    const mRedisClient = {
        connect: jest.fn(),
        duplicate: jest.fn().mockReturnThis(),
        sAdd: jest.fn(),
        sRem: jest.fn(),
        sCard: jest.fn().mockResolvedValue(0),
        sMembers: jest.fn().mockResolvedValue([]),
        sIsMember: jest.fn().mockResolvedValue(false),
        del: jest.fn(),
        json: { set: jest.fn() },
        ft: {
            search: jest.fn(),
            info: jest.fn(),
            create: jest.fn()
        },
        on: jest.fn(),
    };
    return {
        getRedisClient: jest.fn(() => Promise.resolve(mRedisClient)),
        initVectorIndex: jest.fn()
    };
});

describe('Socket.IO Integration', () => {
    let httpServer;
    let io;
    let clientSocket;
    let token;
    let userId;
    let user;

    beforeAll(async () => {
        const { User, Role } = require('../../src/models');

        const [role] = await Role.findOrCreate({
            where: { name: 'user' },
            defaults: { description: 'Standard user' }
        });

        const uniqueId = Date.now();
        user = await User.create({
            username: `socketuser_${uniqueId}`,
            email: `socket_${uniqueId}@example.com`,
            passwordHash: 'hashedpassword',
            roleId: role.id
        });
        userId = user.id;

        token = signTestToken({ id: userId, username: user.username }, process.env.JWT_SECRET);

        // Setup HTTP server and Socket.IO
        httpServer = http.createServer(app);
        io = await initSocketIO(httpServer);
        setupSocketHandlers(io);

        await new Promise((resolve) => {
            httpServer.listen(0, () => resolve());
        });
    }, 30000);

    afterAll(async () => {
        if (clientSocket) clientSocket.close();
        if (io) io.close();
        if (httpServer) await new Promise((resolve) => httpServer.close(resolve));
        if (user) await user.destroy({ force: true });
    });

    beforeEach(() => {
        jest.clearAllMocks();
    });

    it('should connect with valid JWT token', (done) => {
        const port = httpServer.address().port;
        clientSocket = Client(`http://localhost:${port}`, {
            auth: { token }
        });

        clientSocket.on('connect', () => {
            expect(clientSocket.connected).toBe(true);
            clientSocket.close();
            done();
        });

        clientSocket.on('connect_error', (error) => {
            done(error);
        });
    });

    it('should reject connection without token', (done) => {
        const port = httpServer.address().port;
        const badClient = Client(`http://localhost:${port}`);

        badClient.on('connect', () => {
            badClient.close();
            done(new Error('Should not connect without token'));
        });

        badClient.on('connect_error', (error) => {
            expect(error.message).toContain('Authentication error');
            badClient.close();
            done();
        });
    });

    it('should join and leave feed room', (done) => {
        const port = httpServer.address().port;
        clientSocket = Client(`http://localhost:${port}`, {
            auth: { token }
        });

        clientSocket.on('connect', () => {
            clientSocket.emit('join:feed');

            setTimeout(() => {
                clientSocket.emit('leave:feed');
                clientSocket.close();
                done();
            }, 100);
        });
    });

    it('joins a dream room and receives its updates', (done) => {
        const port = httpServer.address().port;
        const dreamId = '11111111-2222-4333-8444-555555555555';
        clientSocket = Client(`http://localhost:${port}`, { auth: { token } });

        clientSocket.on('dream:updated', (payload) => {
            expect(payload.dreamId).toBe(dreamId);
            clientSocket.emit('leave:dream', dreamId);
            clientSocket.close();
            done();
        });

        clientSocket.on('connect', () => {
            clientSocket.emit('join:dream', 'not-a-uuid');
            clientSocket.emit('join:dream', dreamId);
            setTimeout(() => {
                io.to(`dream:${dreamId}`).emit('dream:updated', { dreamId, newState: { text: 'x' } });
            }, 100);
        });
    });
});
