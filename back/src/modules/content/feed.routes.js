const express = require('express');
const feedController = require('./feed.controller');
const { authenticate } = require('../../middleware/auth');
const validate = require('../../middleware/validator');
const { pageQuery } = require('../../utils/pagination');

const router = express.Router();

// Sin caché HTTP: los conteos y "me gusta" cambian con cada interacción.
router.get('/', authenticate, validate(pageQuery), feedController.getFeed);
router.get('/neuro', authenticate, validate(pageQuery), feedController.getNeuroFeed);

module.exports = router;
