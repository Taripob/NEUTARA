const path = require('node:path');
const fs = require('node:fs');
const express = require('express');
const multer = require('multer');
const QRCode = require('qrcode');

const { db, UPLOADS_DIR } = require('../db');
const { newId, generateCoaNumber, generateWarrantyNumber } = require('../util');

const router = express.Router();

const PHOTO_LABELS = ['serial', 'tag', 'logo', 'hardware', 'other'];

const upload = multer({
  storage: multer.diskStorage({
    destination: (req, file, cb) => {
      const dir = path.join(UPLOADS_DIR, req.params.id);
      fs.mkdirSync(dir, { recursive: true });
      cb(null, dir);
    },
    filename: (req, file, cb) => {
      const ext = path.extname(file.originalname).slice(0, 10);
      cb(null, `${Date.now()}-${Math.round(Math.random() * 1e9)}${ext}`);
    },
  }),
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
  return db.prepare('SELECT * FROM products WHERE id = ?').get(id);
}

function getPhotos(id) {
  return db.prepare('SELECT * FROM photos WHERE product_id = ? ORDER BY created_at').all(id);
}

router.get('/', (req, res) => {
  const products = db.prepare('SELECT * FROM products ORDER BY created_at DESC').all();
  res.render('dashboard', { products });
});

router.get('/products/new', (req, res) => {
  const settings = db.prepare('SELECT * FROM settings WHERE id = 1').get();
  res.render('product-form', { product: null, settings });
});

router.post('/products', (req, res) => {
  const b = req.body;
  const id = newId();
  const now = new Date().toISOString();

  db.prepare(
    `INSERT INTO products (
      id, brand, model, product_code, category, price, status,
      check_stitching, check_material, check_logo, check_hardware, check_model_code, checklist_notes,
      serial_number, date_code,
      nfc_supported, nfc_tag_uid, nfc_verified, nfc_note,
      has_original_receipt, receipt_source, receipt_note,
      coa_number, coa_issuer, coa_issued_at, coa_note,
      warranty_number, sold_at, warranty_terms
    ) VALUES (
      @id, @brand, @model, @product_code, @category, @price, @status,
      @check_stitching, @check_material, @check_logo, @check_hardware, @check_model_code, @checklist_notes,
      @serial_number, @date_code,
      @nfc_supported, @nfc_tag_uid, @nfc_verified, @nfc_note,
      @has_original_receipt, @receipt_source, @receipt_note,
      @coa_number, @coa_issuer, @coa_issued_at, @coa_note,
      @warranty_number, @sold_at, @warranty_terms
    )`
  ).run({
    id,
    brand: b.brand || '',
    model: b.model || '',
    product_code: b.product_code || null,
    category: b.category || null,
    price: b.price ? Number(b.price) : null,
    status: b.status || 'available',
    check_stitching: bool(b.check_stitching),
    check_material: bool(b.check_material),
    check_logo: bool(b.check_logo),
    check_hardware: bool(b.check_hardware),
    check_model_code: bool(b.check_model_code),
    checklist_notes: b.checklist_notes || null,
    serial_number: b.serial_number || null,
    date_code: b.date_code || null,
    nfc_supported: bool(b.nfc_supported),
    nfc_tag_uid: b.nfc_tag_uid || null,
    nfc_verified: bool(b.nfc_verified),
    nfc_note: b.nfc_note || null,
    has_original_receipt: bool(b.has_original_receipt),
    receipt_source: b.receipt_source || null,
    receipt_note: b.receipt_note || null,
    coa_number: generateCoaNumber(),
    coa_issuer: b.coa_issuer || null,
    coa_issued_at: now.slice(0, 10),
    coa_note: b.coa_note || null,
    warranty_number: generateWarrantyNumber(),
    sold_at: b.sold_at || null,
    warranty_terms: b.warranty_terms || null,
  });

  res.redirect(`/products/${id}`);
});

router.get('/products/:id', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  const photos = getPhotos(product.id);
  const verifyUrl = `${baseUrl(req)}/verify/${product.id}`;
  res.render('product-detail', { product, photos, photoLabels: PHOTO_LABELS, verifyUrl });
});

router.post('/products/:id', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  const b = req.body;

  db.prepare(
    `UPDATE products SET
      brand = @brand, model = @model, product_code = @product_code, category = @category,
      price = @price, status = @status,
      check_stitching = @check_stitching, check_material = @check_material, check_logo = @check_logo,
      check_hardware = @check_hardware, check_model_code = @check_model_code, checklist_notes = @checklist_notes,
      serial_number = @serial_number, date_code = @date_code,
      nfc_supported = @nfc_supported, nfc_tag_uid = @nfc_tag_uid, nfc_verified = @nfc_verified, nfc_note = @nfc_note,
      has_original_receipt = @has_original_receipt, receipt_source = @receipt_source, receipt_note = @receipt_note,
      coa_issuer = @coa_issuer, coa_note = @coa_note,
      sold_at = @sold_at, warranty_terms = @warranty_terms,
      updated_at = datetime('now')
    WHERE id = @id`
  ).run({
    id: product.id,
    brand: b.brand || '',
    model: b.model || '',
    product_code: b.product_code || null,
    category: b.category || null,
    price: b.price ? Number(b.price) : null,
    status: b.status || 'available',
    check_stitching: bool(b.check_stitching),
    check_material: bool(b.check_material),
    check_logo: bool(b.check_logo),
    check_hardware: bool(b.check_hardware),
    check_model_code: bool(b.check_model_code),
    checklist_notes: b.checklist_notes || null,
    serial_number: b.serial_number || null,
    date_code: b.date_code || null,
    nfc_supported: bool(b.nfc_supported),
    nfc_tag_uid: b.nfc_tag_uid || null,
    nfc_verified: bool(b.nfc_verified),
    nfc_note: b.nfc_note || null,
    has_original_receipt: bool(b.has_original_receipt),
    receipt_source: b.receipt_source || null,
    receipt_note: b.receipt_note || null,
    coa_issuer: b.coa_issuer || null,
    coa_note: b.coa_note || null,
    sold_at: b.sold_at || null,
    warranty_terms: b.warranty_terms || null,
  });

  res.redirect(`/products/${product.id}`);
});

router.post('/products/:id/delete', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  db.prepare('DELETE FROM products WHERE id = ?').run(product.id);
  fs.rmSync(path.join(UPLOADS_DIR, product.id), { recursive: true, force: true });
  res.redirect('/');
});

router.post('/products/:id/photos', upload.single('photo'), (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  if (req.file) {
    const label = PHOTO_LABELS.includes(req.body.label) ? req.body.label : 'other';
    db.prepare('INSERT INTO photos (product_id, label, file_name) VALUES (?, ?, ?)').run(
      product.id,
      label,
      req.file.filename
    );
  }
  res.redirect(`/products/${product.id}`);
});

router.post('/products/:id/photos/:photoId/delete', (req, res) => {
  const photo = db
    .prepare('SELECT * FROM photos WHERE id = ? AND product_id = ?')
    .get(req.params.photoId, req.params.id);
  if (photo) {
    fs.rmSync(path.join(UPLOADS_DIR, req.params.id, photo.file_name), { force: true });
    db.prepare('DELETE FROM photos WHERE id = ?').run(photo.id);
  }
  res.redirect(`/products/${req.params.id}`);
});

router.get('/products/:id/certificate', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  const settings = db.prepare('SELECT * FROM settings WHERE id = 1').get();
  res.render('certificate', { product, settings });
});

router.get('/products/:id/warranty', (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).render('404');
  const settings = db.prepare('SELECT * FROM settings WHERE id = 1').get();
  res.render('warranty', { product, settings });
});

router.get('/products/:id/qrcode.png', async (req, res) => {
  const product = getProduct(req.params.id);
  if (!product) return res.status(404).end();
  const url = `${baseUrl(req)}/verify/${product.id}`;
  res.type('png');
  QRCode.toFileStream(res, url, { width: 320, margin: 1 });
});

module.exports = router;
