const express = require('express');
const db = require('../db');
const { asyncHandler } = require('../util');

const router = express.Router();

function maskSerial(serial) {
  if (!serial) return null;
  if (serial.length <= 4) return serial;
  return `${serial.slice(0, 2)}${'•'.repeat(serial.length - 4)}${serial.slice(-2)}`;
}

router.get(
  '/:id',
  asyncHandler(async (req, res) => {
    const product = await db.get('SELECT * FROM products WHERE id = ?', [req.params.id]);
    if (!product) return res.status(404).render('verify-not-found');

    const photos = await db.all(
      'SELECT * FROM photos WHERE product_id = ? ORDER BY created_at',
      [product.id]
    );
    const settings = await db.get('SELECT * FROM settings WHERE id = 1');

    res.render('verify', {
      product,
      photos,
      settings,
      maskedSerial: maskSerial(product.serial_number),
    });
  })
);

module.exports = router;
