const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const { checkQuota } = require('../../middleware/quota.middleware');
const validate = require('../../middleware/validator');
const assistService = require('./assist.service');
const mentorService = require('../../services/mentor.service');
const { NotFoundError } = require('../../utils/errors');

const router = express.Router();
router.use(authenticate);

const text = z.string().trim().min(1).max(1000);

/** POST /api/v1/assist/smart-replies — { message, language? } → { replies: string[] } */
router.post('/smart-replies',
    validate(z.object({ body: z.object({ message: text, language: z.string().regex(/^[a-z]{2}(-[A-Z]{2})?$/).optional() }) })),
    checkQuota('AI_ASSIST'),
    async (req, res, next) => {
        try {
            const replies = await assistService.smartReplies(req.body.message, req.body.language);
            res.json({ success: true, data: { replies } });
        } catch (err) {
            next(err);
        }
    });

/** POST /api/v1/assist/sentiment — { text } → { sentiment } */
router.post('/sentiment',
    validate(z.object({ body: z.object({ text }) })),
    checkQuota('AI_ASSIST'),
    async (req, res, next) => {
        try {
            res.json({ success: true, data: { sentiment: await assistService.sentiment(req.body.text) } });
        } catch (err) {
            next(err);
        }
    });

/** GET /api/v1/assist/mentors — mentores de IA disponibles. */
router.get('/mentors', (req, res) => {
    res.json({ success: true, data: mentorService.list() });
});

/** POST /api/v1/assist/mentors/:mentorId/chat — { message, history? } → { reply } */
router.post('/mentors/:mentorId/chat',
    validate(z.object({
        params: z.object({ mentorId: z.string().regex(/^[a-z]{2,20}$/) }),
        body: z.object({
            message: text,
            history: z.array(z.object({
                role: z.enum(['user', 'mentor']),
                content: z.string().max(4000),
            })).max(20).optional(),
        }),
    })),
    checkQuota('AI_ASSIST'),
    async (req, res, next) => {
        try {
            const reply = await mentorService.interact(req.user.id, req.params.mentorId, req.body.message, req.body.history);
            res.json({ success: true, data: { reply } });
        } catch (err) {
            if (err instanceof mentorService.UnknownAgentError) return next(new NotFoundError('Mentor no encontrado.'));
            next(err);
        }
    });

module.exports = router;
