'use strict';

const path = require('node:path');

const NOT_FOUND_PAGE = path.join(__dirname, '..', '..', 'public', '404.html');

// Unknown address. The API answers in JSON; a browser asking for a page gets the 404 page (status 404, not 200).
function notFound(req, res) {
  const isApi = req.path === '/api' || req.path.startsWith('/api/');
  if (!isApi && (req.method === 'GET' || req.method === 'HEAD')) {
    return res.status(404).sendFile(NOT_FOUND_PAGE, (err) => {
      if (err && !res.headersSent) res.type('text/plain').send('Page not found');
    });
  }
  return res.status(404).json({ error: 'Not found' });
}

// eslint-disable-next-line no-unused-vars
function errorHandler(err, _req, res, _next) {
  const status = err.status || 500;
  console.error(`[error] ${status}:`, err.message);
  // Never leak internals (stack traces, SQL, connection strings) to the client.
  res.status(status).json({ error: err.publicMessage || (status === 500 ? 'Internal server error' : err.message) });
}

module.exports = { notFound, errorHandler, NOT_FOUND_PAGE };
