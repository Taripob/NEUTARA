const crypto = require('node:crypto');

function newId() {
  return crypto.randomUUID();
}

function shortCode() {
  return crypto.randomBytes(4).toString('hex').toUpperCase();
}

function todayCompact() {
  return new Date().toISOString().slice(0, 10).replace(/-/g, '');
}

function generateCoaNumber() {
  return `COA-${todayCompact()}-${shortCode()}`;
}

function generateWarrantyNumber() {
  return `WNT-${todayCompact()}-${shortCode()}`;
}

module.exports = { newId, generateCoaNumber, generateWarrantyNumber };
