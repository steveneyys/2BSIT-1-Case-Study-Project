-- S4-DBA-02: payment balance per sale and per customer.
-- Uses sales_total (018). Deleted payments and deleted sales are ignored.

CREATE OR REPLACE VIEW sales_balance AS
SELECT t.transno,
       t.salesdate,
       t.custno,
       t.empno,
       t.total_amount,
       COALESCE(p.total_paid, 0)                     AS total_paid,
       t.total_amount - COALESCE(p.total_paid, 0)    AS balance,
       CASE
         WHEN t.total_amount = 0 AND COALESCE(p.total_paid, 0) = 0 THEN 'No amount'
         WHEN COALESCE(p.total_paid, 0) = 0                        THEN 'Unpaid'
         WHEN COALESCE(p.total_paid, 0) < t.total_amount           THEN 'Partial'
         WHEN COALESCE(p.total_paid, 0) = t.total_amount           THEN 'Paid'
         ELSE 'Overpaid'
       END                                           AS pay_status,
       t.lines_without_price
FROM sales_total t
LEFT JOIN (
    SELECT transno, SUM(amount) AS total_paid
    FROM payment
    WHERE NOT is_deleted
    GROUP BY transno
) p ON p.transno = t.transno;

CREATE OR REPLACE VIEW customer_balance AS
SELECT c.custno,
       c.custname,
       COUNT(b.transno)                    AS sales_count,
       COALESCE(SUM(b.total_amount), 0)    AS total_amount,
       COALESCE(SUM(b.total_paid), 0)      AS total_paid,
       COALESCE(SUM(b.balance), 0)         AS balance
FROM customer c
LEFT JOIN sales_balance b ON b.custno = c.custno
WHERE NOT c.is_deleted
GROUP BY c.custno, c.custname;
