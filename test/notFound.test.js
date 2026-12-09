'use strict';

// 404 page: unknown pages get the HTML page with status 404; the API keeps answering in JSON.
const test = require('node:test');
const assert = require('node:assert');
const fs = require('node:fs');
const { notFound, NOT_FOUND_PAGE } = require('../src/middleware/errorHandler');

function res() {
  const r = { code: null, body: null, file: null, headersSent: false, status(c) { r.code = c; return r; }, json(b) { r.body = b; return r; }, type() { return r; }, send(b) { r.body = b; return r; }, sendFile(f, cb) { r.file = f; r.cb = cb; return r; } };
  return r;
}

test('an unknown page for a browser is the 404 page with status 404', () => {
  for (const method of ['GET', 'HEAD']) {
    const r = res();
    notFound({ method, path: '/nope.html' }, r);
    assert.strictEqual(r.code, 404);
    assert.strictEqual(r.file, NOT_FOUND_PAGE);
  }
});

test('an unknown API address is JSON, never the page', () => {
  for (const [method, path] of [['GET', '/api/nothing'], ['GET', '/api'], ['POST', '/api/sales/x/y'], ['DELETE', '/api/zzz']]) {
    const r = res();
    notFound({ method, path }, r);
    assert.strictEqual(r.code, 404);
    assert.deepStrictEqual(r.body, { error: 'Not found' });
    assert.strictEqual(r.file, null);
  }
});

test('a non-GET request to an unknown page is JSON too', () => {
  const r = res();
  notFound({ method: 'POST', path: '/nope' }, r);
  assert.deepStrictEqual([r.code, r.body], [404, { error: 'Not found' }]);
});

test('if the page file cannot be read, plain text is sent instead of an error', () => {
  const r = res();
  notFound({ method: 'GET', path: '/x' }, r);
  r.cb(new Error('ENOENT'));
  assert.strictEqual(r.body, 'Page not found');
});

test('the page exists, says 404, and puts the address in as text (no innerHTML)', () => {
  const html = fs.readFileSync(NOT_FOUND_PAGE, 'utf8');
  assert.match(html, /404/);
  assert.match(html, /textContent = window\.location\.pathname/);
  assert.ok(!/innerHTML/.test(html));
  assert.match(html, /href="\/home\.html"/);
});
