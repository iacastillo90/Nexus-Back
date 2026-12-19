const newsService = require('../../src/services/news.service');
const AIFactory = require('../../src/services/ai/ai.factory');
const vibesService = require('../../src/modules/communications/vibes.service');
const postService = require('../../src/modules/content/post.service');
const { User, Post } = require('../../src/models');

// Mock dependencies
jest.mock('../../src/services/ai/ai.factory');
jest.mock('../../src/modules/communications/vibes.service');
jest.mock('../../src/modules/content/post.service');
jest.mock('../../src/models', () => ({
    User: { findByPk: jest.fn(), findOne: jest.fn() },
    Post: { findAll: jest.fn() },
    Sequelize: { Op: { gte: 'gte' } }
}));
jest.mock('../../src/utils/logger', () => ({
    info: jest.fn(),
    error: jest.fn(),
    warn: jest.fn()
}));

describe('Phase 4 Services', () => {
    beforeEach(() => {
        jest.clearAllMocks();
    });

    describe('News Service', () => {
        it('should generate daily briefing', async () => {
            // Mock Bot User
            User.findOne.mockResolvedValue({ id: 'bot-id', username: 'NexusNews' });

            // Mock Trends (Posts)
            Post.findAll.mockResolvedValue(Array(10).fill({ content: 'Nexus is great', sentiment: 'positive' }));

            // Mock AI
            const mockProvider = {
                generateText: jest.fn().mockResolvedValue('BREAKING: Nexus is live! 🚀')
            };
            AIFactory.getProvider.mockReturnValue(mockProvider);

            // Mock Post Creation
            postService.createPost.mockResolvedValue({ id: 'news-post-1' });

            const result = await newsService.generateDailyBriefing();

            expect(result).toBeDefined();
            expect(postService.createPost).toHaveBeenCalledWith(
                'bot-id',
                'BREAKING: Nexus is live! 🚀',
                null, null, null, null,
                expect.any(Object)
            );
        });
    });
});

