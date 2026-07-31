const express = require('express');
const { db } = require('../db');

const router = express.Router();

router.get('/', (req, res) => {
  const settings = db.prepare('SELECT * FROM settings WHERE id = 1').get();
  res.render('settings', { settings });
});

router.post('/', (req, res) => {
  const b = req.body;
  db.prepare(
    `UPDATE settings SET shop_name = @shop_name, shop_contact = @shop_contact,
      refund_policy = @refund_policy, default_warranty_terms = @default_warranty_terms
     WHERE id = 1`
  ).run({
    shop_name: b.shop_name || 'ร้านของเรา',
    shop_contact: b.shop_contact || '',
    refund_policy: b.refund_policy || '',
    default_warranty_terms: b.default_warranty_terms || '',
  });
  res.redirect('/settings');
});

module.exports = router;
