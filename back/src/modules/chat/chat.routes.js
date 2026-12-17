const express = require('express');
const { z } = require('zod');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { pageQuery, readPage } = require('../../utils/pagination');
const chat = require('./chat.service');
const realtime = require('./chat.realtime');

const wrap = (fn) => async (req, res, next) => {
    try {
        await fn(req, res);
    } catch (err) {
        next(err);
    }
};

const conversationParam = validate(z.object({ params: z.object({ conversationId: z.string().uuid() }) }));

/** /api/v1/conversations */
const conversations = express.Router();
conversations.use(authenticate);

conversations.get('/', validate(pageQuery), wrap(async (req, res) => {
    res.json({ success: true, data: await chat.listConversations(req.user.id, readPage(req.query, 50)) });
}));

conversations.post('/', validate(z.object({ body: z.object({ recipientId: z.string().uuid() }) })), wrap(async (req, res) => {
    res.status(201).json({ success: true, data: await chat.openConversation(req.user.id, req.body.recipientId) });
}));

conversations.get('/:conversationId/messages', conversationParam, validate(pageQuery), wrap(async (req, res) => {
    res.json({ success: true, data: await chat.listMessages(req.user.id, req.params.conversationId, readPage(req.query, 30)) });
}));

conversations.post('/:conversationId/messages', conversationParam,
    validate(z.object({ body: z.object({ content: z.string().trim().min(1).max(4000) }) })),
    wrap(async (req, res) => {
        const { message, partners } = await chat.sendMessage(req.user.id, req.params.conversationId, req.body.content);
        await realtime.deliver(message, partners);
        res.status(201).json({ success: true, data: message });
    }));

conversations.post('/:conversationId/read', conversationParam, wrap(async (req, res) => {
    const partners = await chat.markRead(req.user.id, req.params.conversationId);
    realtime.emitRead(req.params.conversationId, req.user.id, partners);
    res.json({ success: true });
}));

/** /api/v1/messages */
const messages = express.Router();
messages.use(authenticate);

messages.delete('/:messageId', validate(z.object({ params: z.object({ messageId: z.string().uuid() }) })), wrap(async (req, res) => {
    const { conversationId, partners } = await chat.deleteMessage(req.user.id, req.params.messageId);
    realtime.emitDeleted(conversationId, req.params.messageId, partners);
    res.status(204).end();
}));

module.exports = { conversations, messages };
