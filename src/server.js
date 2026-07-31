// Local dev entry point only. On Netlify, netlify/functions/app.js is the
// real entry point (via serverless-http) and this file is not used.
const app = require('./app');

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log(`NEUTARA running on http://localhost:${port}`);
});
