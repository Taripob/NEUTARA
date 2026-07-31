const express = require('express');
const db = require('../db');
const { asyncHandler } = require('../util');

const router = express.Router();

router.get(
  '/',
  asyncHandler(async (req, res) => {
    const settings = await db.get('SELECT * FROM settings WHERE id = 1');
    res.render('settings', { settings });
  })
);

router.post(
  '/',
  asyncHandler(async (req, res) => {
    const b = req.body;
    await db.run(
      `UPDATE settings SET shop_name = ?, shop_contact = ?,
        refund_policy = ?, default_warranty_terms = ?
       WHERE id = 1`,
      [
        b.shop_name || 'ร้านของเรา',
        b.shop_contact || '',
        b.refund_policy || '',
        b.default_warranty_terms || '',
      ]
    );
    res.redirect('/settings');
  })
);

module.exports = router;
