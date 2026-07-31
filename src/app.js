require('dotenv').config();
const path = require('node:path');
const express = require('express');
const basicAuth = require('express-basic-auth');

const productsRouter = require('./routes/products');
const verifyRouter = require('./routes/verify');
const settingsRouter = require('./routes/settings');

const app = express();

app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'views'));

app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// CSS is public so the customer-facing /verify page (reached by scanning the
// QR code) can render without logging in. Evidence photos live on Cloudinary
// now, so there is no local /uploads static route to serve.
app.use('/css', express.static(path.join(__dirname, 'public', 'css')));

app.use('/verify', verifyRouter);

app.get('/health', (req, res) => res.json({ ok: true }));

// Everything else is the shop's admin panel and requires a login.
app.use(
  basicAuth({
    users: { [process.env.ADMIN_USER || 'admin']: process.env.ADMIN_PASS || 'change-me' },
    challenge: true,
    realm: 'NEUTARA Admin',
  })
);

app.use('/settings', settingsRouter);
app.use('/', productsRouter);

app.use((req, res) => res.status(404).render('404'));

// eslint-disable-next-line no-unused-vars
app.use((err, req, res, next) => {
  console.error(err);
  res.status(500).send('เกิดข้อผิดพลาดในระบบ กรุณาลองใหม่อีกครั้ง');
});

module.exports = app;
