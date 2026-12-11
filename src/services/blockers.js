'use strict';

const repo = require('../repositories/blockerRepo');

// One group of blocking records: { label, count, items: [{ text, href }], more }. The screen turns each item into a link
// to the page where that record can be soft deleted first. Only keys are sent (see blockerRepo).
const group = (label, count, rows, toItem) => (count > 0 ? { label, count, items: rows.map(toItem), more: Math.max(0, count - rows.length) } : null);
const plural = (n, one, many) => `${n} ${n === 1 ? one : many}`;
const compact = (groups) => groups.filter(Boolean);

const salesLink = (r) => ({ text: r.transno, href: `/sales.html?search=${encodeURIComponent(r.transno)}` });
const historyLink = (r) => ({ text: `Employee ${r.empno}, effective ${r.effdate}`, href: `/job-history.html?empno=${encodeURIComponent(r.empno)}` });
const saleLink = (r) => ({ text: r.transno, href: `/sale.html?transno=${encodeURIComponent(r.transno)}` });

async function forCustomer(db, custno, n) {
  return compact([group(plural(n, 'active sale', 'active sales'), n, await repo.salesOfCustomer(db, custno), salesLink)]);
}
async function forDepartment(db, code, n) {
  return compact([group(plural(n, 'job history record', 'job history records'), n, await repo.historyOfDepartment(db, code), historyLink)]);
}
async function forJob(db, code, n) {
  return compact([group(plural(n, 'job history record', 'job history records'), n, await repo.historyOfJob(db, code), historyLink)]);
}
async function forEmployee(db, empno, c) {
  return compact([
    group(plural(c.history, 'job history record', 'job history records'), c.history, c.history ? await repo.historyOfEmployee(db, empno) : [], historyLink),
    group(plural(c.sales, 'sales record', 'sales records'), c.sales, c.sales ? await repo.salesOfEmployee(db, empno) : [], salesLink),
  ]);
}
async function forProduct(db, code, c) {
  return compact([
    group(plural(c.prices, 'price', 'prices'), c.prices, c.prices ? await repo.pricesOfProduct(db, code) : [],
      (r) => ({ text: `Price effective ${r.effdate}`, href: `/products.html?prices=${encodeURIComponent(code)}` })),
    group(plural(c.lines, 'sale line', 'sale lines'), c.lines, c.lines ? await repo.linesOfProduct(db, code) : [], saleLink),
  ]);
}
async function forSale(db, transno, c) {
  return compact([
    group(plural(c.lines, 'active line item', 'active line items'), c.lines, c.lines ? await repo.linesOfSale(db, transno) : [],
      (r) => ({ text: `Line ${r.prodcode}`, href: `/sale.html?transno=${encodeURIComponent(transno)}` })),
    group(plural(c.payments, 'active payment', 'active payments'), c.payments, c.payments ? await repo.paymentsOfSale(db, transno) : [],
      (r) => ({ text: `Payment ${r.orno}`, href: `/payments.html?search=${encodeURIComponent(transno)}` })),
  ]);
}

module.exports = { forCustomer, forDepartment, forJob, forEmployee, forProduct, forSale, group };
