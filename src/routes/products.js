const express = require('express');
const multer = require('multer');
const QRCode = require('qrcode');

const db = require('../db');
const cloudinary = require('../cloudinary');
const { newId, generateCoaNumber, generateWarrantyNumber, asyncHandler } = require('../util');

const router = express.Router();

const PHOTO_LABELS = ['serial', 'tag', 'logo', 'hardware', 'other'];

const upload = multer({
  storage: multer.memoryStorage(),
  limits: { fileSize: 8 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    cb(null, /^image\//.test(file.mimetype));
  },
});

function bool(v) {
  return v ? 1 : 0;
}

function baseUrl(req) {
  return process.env.BASE_URL || `${req.protocol}://${req.get('host')}`;
}

function getProduct(id) {
  return db.get('SELECT * FROM products WHERE id = ?', [id]);
}

function getPhotos(id) {
  return db.all('SELECT * FROM photos WHERE product_id = ? ORDER BY created_at', [id]);
}

function productFields(b) {
  return [
    b.brand || '',
    b.model || '',
    b.product_code || null,
    b.category || null,
    b.price ? Number(b.price) : null,
    b.status || 'available',
    bool(b.check_stitching),
    bool(b.check_material),
    bool(b.check_logo),
    bool(b.check_hardware),
    bool(b.check_model_code),
    b.checklist_notes || null,
    b.serial_number || null,
    b.date_code || null,
    bool(b.nfc_supported),
    b.nfc_tag_uid || null,
    bool(b.nfc_verified),
    b.nfc_note || null,
    bool(b.has_original_receipt),
    b.receipt_source || null,
    b.receipt_note || null,
  ];
}

router.get(
  '/',
  asyncHandler(async (req, res) => {
    const products = await db.all('SELECT * FROM products ORDER BY created_at DESC');
    res.render('dashboard', { products });
  })
);

router.get(
  '/products/new',
  asyncHandler(async (req, res) => {
    const settings = await db.get('SELECT * FROM settings WHERE id = 1');
    res.render('product-form', { product: null, settings });
  })
);

router.post(
  '/products',
  asyncHandler(async (req, res) => {
    const b = req.body;
    const id = newId();
    const now = new Date().toISOString();

    await db.run(
      `INSERT INTO products (
        id, brand, model, product_code, category, price, status,
        check_stitching, check_material, check_logo, check_hardware, check_model_code, checklist_notes,
        serial_number, date_code,
        nfc_supported, nfc_tag_uid, nfc_verified, nfc_note,
        has_original_receipt, receipt_source, receipt_note,
        coa_number, coa_issuer, coa_issued_at, coa_note,
        warranty_number, sold_at, warranty_terms
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`,
      [
        id,
        ...productFields(b),
        generateCoaNumber(),
        b.coa_issuer || null,
        now.slice(0, 10),
        b.coa_note || null,
        generateWarrantyNumber(),
        b.sold_at || null,
        b.warranty_terms || null,
      ]
    );

    res.redirect(`/products/${id}`);
  })
);

router.get(
  '/products/:id',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    const photos = await getPhotos(product.id);
    const verifyUrl = `${baseUrl(req)}/verify/${product.id}`;
    res.render('product-detail', { product, photos, photoLabels: PHOTO_LABELS, verifyUrl });
  })
);

router.post(
  '/products/:id',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    const b = req.body;

    await db.run(
      `UPDATE products SET
        brand = ?, model = ?, product_code = ?, category = ?,
        price = ?, status = ?,
        check_stitching = ?, check_material = ?, check_logo = ?,
        check_hardware = ?, check_model_code = ?, checklist_notes = ?,
        serial_number = ?, date_code = ?,
        nfc_supported = ?, nfc_tag_uid = ?, nfc_verified = ?, nfc_note = ?,
        has_original_receipt = ?, receipt_source = ?, receipt_note = ?,
        coa_issuer = ?, coa_note = ?,
        sold_at = ?, warranty_terms = ?,
        updated_at = datetime('now')
      WHERE id = ?`,
      [
        ...productFields(b),
        b.coa_issuer || null,
        b.coa_note || null,
        b.sold_at || null,
        b.warranty_terms || null,
        product.id,
      ]
    );

    res.redirect(`/products/${product.id}`);
  })
);

router.post(
  '/products/:id/delete',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    const photos = await getPhotos(product.id);
    await Promise.all(photos.map((photo) => cloudinary.destroy(photo.public_id).catch(() => {})));
    await db.run('DELETE FROM products WHERE id = ?', [product.id]);
    res.redirect('/');
  })
);

router.post(
  '/products/:id/photos',
  upload.single('photo'),
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    if (req.file) {
      const label = PHOTO_LABELS.includes(req.body.label) ? req.body.label : 'other';
      const result = await cloudinary.uploadBuffer(req.file.buffer, `neutara/${product.id}`);
      await db.run('INSERT INTO photos (product_id, label, url, public_id) VALUES (?, ?, ?, ?)', [
        product.id,
        label,
        result.secure_url,
        result.public_id,
      ]);
    }
    res.redirect(`/products/${product.id}`);
  })
);

router.post(
  '/products/:id/photos/:photoId/delete',
  asyncHandler(async (req, res) => {
    const photo = await db.get('SELECT * FROM photos WHERE id = ? AND product_id = ?', [
      req.params.photoId,
      req.params.id,
    ]);
    if (photo) {
      await cloudinary.destroy(photo.public_id).catch(() => {});
      await db.run('DELETE FROM photos WHERE id = ?', [photo.id]);
    }
    res.redirect(`/products/${req.params.id}`);
  })
);

router.get(
  '/products/:id/certificate',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    const settings = await db.get('SELECT * FROM settings WHERE id = 1');
    res.render('certificate', { product, settings });
  })
);

router.get(
  '/products/:id/warranty',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).render('404');
    const settings = await db.get('SELECT * FROM settings WHERE id = 1');
    res.render('warranty', { product, settings });
  })
);

router.get(
  '/products/:id/qrcode.png',
  asyncHandler(async (req, res) => {
    const product = await getProduct(req.params.id);
    if (!product) return res.status(404).end();
    const url = `${baseUrl(req)}/verify/${product.id}`;
    const buffer = await QRCode.toBuffer(url, { width: 320, margin: 1 });
    res.type('png').send(buffer);
  })
);

module.exports = router;
