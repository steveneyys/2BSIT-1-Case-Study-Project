-- S4-DBA-01: sales line amounts and sale totals.
-- Price rule: the price in force on the sale date = latest pricehist row with effdate <= salesdate.
-- Deleted sales, deleted lines and deleted prices are ignored.

CREATE OR REPLACE VIEW sales_line_amount AS
SELECT sd.transno,
       s.salesdate,
       s.custno,
       s.empno,
       sd.prodcode,
       sd.quantity,
       pr.unitprice,
       sd.quantity * pr.unitprice AS line_amount   -- NULL when no price existed on the sale date
FROM salesdetail sd
JOIN sales s ON s.transno = sd.transno AND NOT s.is_deleted
LEFT JOIN LATERAL (
    SELECT p.unitprice
    FROM pricehist p
    WHERE p.prodcode = sd.prodcode
      AND p.effdate <= s.salesdate
      AND NOT p.is_deleted
    ORDER BY p.effdate DESC
    LIMIT 1
) pr ON TRUE
WHERE NOT sd.is_deleted;

CREATE OR REPLACE VIEW sales_total AS
SELECT s.transno,
       s.salesdate,
       s.custno,
       s.empno,
       COUNT(l.prodcode)                                    AS line_count,
       COALESCE(SUM(l.quantity), 0)                         AS total_quantity,
       COALESCE(SUM(l.line_amount), 0)                      AS total_amount,
       COUNT(l.prodcode) FILTER (WHERE l.unitprice IS NULL) AS lines_without_price
FROM sales s
LEFT JOIN sales_line_amount l ON l.transno = s.transno
WHERE NOT s.is_deleted
GROUP BY s.transno, s.salesdate, s.custno, s.empno;
