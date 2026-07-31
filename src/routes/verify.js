const express = require('express');
const { db } = require('../db');

const router = express.Router();

function maskSerial(serial) {
  if (!serial) return null;
  if (serial.length <= 4) return serial;
  return `${serial.slice(0, 2)}${'•'.repeat(serial.length - 4)}${serial.slice(-2)}`;
}

router.get('/:id', (req, res) => {
  const product = db.prepare('SELECT * FROM products WHERE id = ?').get(req.params.id);
  if (!product) return res.status(404).render('verify-not-found');

  const photos = db
    .prepare('SELECT * FROM photos WHERE product_id = ? ORDER BY created_at')
    .all(product.id);
  const settings = db.prepare('SELECT * FROM settings WHERE id = 1').get();

  res.render('verify', {
    product,
    photos,
    settings,
    maskedSerial: maskSerial(product.serial_number),
  });
});

module.exports = router;
