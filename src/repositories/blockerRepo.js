'use strict';

// "What is in the way?" lookups used when a soft delete is refused. Read-only, keys only (no names, amounts or salaries),
// at most LIMIT rows each; the caller already knows the real count.
const LIMIT = 10;

const run = async (db, sql, params) => (await db.query(sql, params)).rows;

const salesOfCustomer = (db, custno) => run(db, `SELECT transno FROM sales_active WHERE custno = $1 ORDER BY transno LIMIT ${LIMIT}`, [custno]);
const salesOfEmployee = (db, empno) => run(db, `SELECT transno FROM sales_active WHERE empno = $1 ORDER BY transno LIMIT ${LIMIT}`, [empno]);

const HISTORY = `SELECT empno, to_char(effdate, 'YYYY-MM-DD') AS effdate FROM jobhistory_active`;
const historyOfDepartment = (db, code) => run(db, `${HISTORY} WHERE deptcode = $1 ORDER BY empno, effdate LIMIT ${LIMIT}`, [code]);
const historyOfJob = (db, code) => run(db, `${HISTORY} WHERE jobcode = $1 ORDER BY empno, effdate LIMIT ${LIMIT}`, [code]);
const historyOfEmployee = (db, empno) => run(db, `${HISTORY} WHERE empno = $1 ORDER BY effdate LIMIT ${LIMIT}`, [empno]);

const pricesOfProduct = (db, code) => run(db, `SELECT to_char(effdate, 'YYYY-MM-DD') AS effdate FROM pricehist WHERE prodcode = $1 AND NOT is_deleted ORDER BY effdate DESC LIMIT ${LIMIT}`, [code]);
const linesOfProduct = (db, code) => run(db, `SELECT transno FROM salesdetail WHERE prodcode = $1 AND NOT is_deleted ORDER BY transno LIMIT ${LIMIT}`, [code]);

const linesOfSale = (db, transno) => run(db, `SELECT prodcode FROM salesdetail_active WHERE transno = $1 ORDER BY prodcode LIMIT ${LIMIT}`, [transno]);
const paymentsOfSale = (db, transno) => run(db, `SELECT orno FROM payment_active WHERE transno = $1 ORDER BY orno LIMIT ${LIMIT}`, [transno]);

module.exports = {
  LIMIT, salesOfCustomer, salesOfEmployee, historyOfDepartment, historyOfJob, historyOfEmployee,
  pricesOfProduct, linesOfProduct, linesOfSale, paymentsOfSale,
};
