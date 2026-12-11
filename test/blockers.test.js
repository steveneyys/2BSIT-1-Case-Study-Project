'use strict';
const test = require('node:test');
const assert = require('node:assert');
const blockers = require('../src/services/blockers');
const repo = require('../src/repositories/blockerRepo');

// A fake client that answers every blocker query with the rows it is given.
const client = (rows) => ({ query: async (sql) => { client.last = sql; return { rows }; } });

test('forProduct: prices and sale lines are listed as links, keys only, with "and N more"', async () => {
  const c = { query: async (sql) => ({ rows: /pricehist/.test(sql) ? [{ prodcode: 'P1', effdate: '2026-01-01' }] : [{ transno: 'TR000001' }] }) };
  const out = await blockers.forProduct(c, 'P1', { prices: 12, lines: 1 });
  assert.ok(Array.isArray(out) && out.length >= 1);
  for (const g of out) {
    assert.ok(g.label && Array.isArray(g.items));
    for (const it of g.items) assert.match(it.href, /^\/[a-z-]+\.html\?/);
  }
  const prices = out.find((g) => /price/i.test(g.label));
  assert.strictEqual(prices.more, 11);
  assert.match(prices.items[0].href, /products\.html\?prices=P1/);
});

test('blocker queries are read-only, limited, and select no names, amounts or salaries', () => {
  const src = Object.values(repo).map(String).join('\n');
  assert.ok(!/\b(INSERT|UPDATE|DELETE)\b/i.test(src));
  assert.ok(!/custname|empname|salary|amount|price\b|firstname|lastname/i.test(src.replace(/pricehist|prices/gi, '')));
  assert.match(src, /LIMIT/);
});
