const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const { checkQuota } = require('../../middleware/quota.middleware');
const validate = require('../../middleware/validator');
const assistService = require('./assist.service');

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

module.exports = router;
