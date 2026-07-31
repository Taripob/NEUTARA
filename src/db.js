const path = require('node:path');
const fs = require('node:fs');
const Database = require('better-sqlite3');

const DATA_DIR = path.join(__dirname, '..', 'data');
const UPLOADS_DIR = path.join(DATA_DIR, 'uploads');
fs.mkdirSync(UPLOADS_DIR, { recursive: true });

const db = new Database(path.join(DATA_DIR, 'neutara.db'));
db.pragma('journal_mode = WAL');
db.pragma('foreign_keys = ON');

db.exec(`
CREATE TABLE IF NOT EXISTS products (
  id TEXT PRIMARY KEY,
  brand TEXT NOT NULL,
  model TEXT NOT NULL,
  product_code TEXT,
  category TEXT,
  price REAL,
  status TEXT NOT NULL DEFAULT 'available',

  -- 1. ตัวสินค้าแท้: checklist จากรายละเอียดสินค้า
  check_stitching INTEGER NOT NULL DEFAULT 0,
  check_material INTEGER NOT NULL DEFAULT 0,
  check_logo INTEGER NOT NULL DEFAULT 0,
  check_hardware INTEGER NOT NULL DEFAULT 0,
  check_model_code INTEGER NOT NULL DEFAULT 0,
  checklist_notes TEXT,

  -- 2. Serial / Date code / Product code
  serial_number TEXT,
  date_code TEXT,

  -- 3. NFC / digital authentication
  nfc_supported INTEGER NOT NULL DEFAULT 0,
  nfc_tag_uid TEXT,
  nfc_verified INTEGER NOT NULL DEFAULT 0,
  nfc_note TEXT,

  -- 4. ใบเสร็จเดิม
  has_original_receipt INTEGER NOT NULL DEFAULT 0,
  receipt_source TEXT,
  receipt_note TEXT,

  -- 5. Certificate of Authenticity (ออกเองโดยร้าน)
  coa_number TEXT,
  coa_issuer TEXT,
  coa_issued_at TEXT,
  coa_note TEXT,

  -- 7. ใบรับประกันความแท้จากร้าน
  warranty_number TEXT,
  sold_at TEXT,
  warranty_terms TEXT,

  created_at TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS photos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  product_id TEXT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  label TEXT NOT NULL,
  file_name TEXT NOT NULL,
  created_at TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS settings (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  shop_name TEXT NOT NULL DEFAULT 'ร้านของเรา',
  shop_contact TEXT NOT NULL DEFAULT '',
  refund_policy TEXT NOT NULL DEFAULT 'หากตรวจพบว่าสินค้าไม่ใช่ของแท้ ทางร้านยินดีรับคืนสินค้าและคืนเงินเต็มจำนวนภายใน 7 วันนับจากวันที่ซื้อ โดยสินค้าต้องอยู่ในสภาพเดิมครบตามอุปกรณ์ที่ได้รับ',
  default_warranty_terms TEXT NOT NULL DEFAULT 'ร้านรับประกันว่าสินค้าชิ้นนี้ผ่านการตรวจสอบความแท้ตามรายละเอียดที่ระบุในใบรับประกันฉบับนี้ ณ วันที่จำหน่าย หากพบว่าไม่ตรงตามที่ระบุ ลูกค้าสามารถติดต่อร้านเพื่อขอคืนสินค้าได้ตามนโยบายคืนเงิน'
);

INSERT OR IGNORE INTO settings (id) VALUES (1);
`);

module.exports = { db, UPLOADS_DIR };
