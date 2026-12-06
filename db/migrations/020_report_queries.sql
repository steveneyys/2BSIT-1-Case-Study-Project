-- S4-DBA-03: report queries for the seven reports in the Student Guide (section 3.7).
-- No-input reports are views. Reports with inputs are functions (views cannot take parameters).
-- All of them ignore soft-deleted rows and use the price in force on the sale date (018).

-- 1. Product Master List: active products with the current price (NULL if no price yet)
CREATE OR REPLACE VIEW report_product_master AS
SELECT p.prodcode, p.description, p.unit, cur.unitprice AS current_price, cur.effdate AS price_since
  FROM product p
  LEFT JOIN LATERAL (
        SELECT h.unitprice, h.effdate
          FROM pricehist h
         WHERE h.prodcode = p.prodcode AND NOT h.is_deleted AND h.effdate <= CURRENT_DATE
         ORDER BY h.effdate DESC
         LIMIT 1
  ) cur ON TRUE
 WHERE NOT p.is_deleted
 ORDER BY p.prodcode;

-- 2. Active Employees: not separated (sepdate is empty)
CREATE OR REPLACE VIEW report_active_employees AS
SELECT empno, lastname, firstname, gender, hiredate, jobdesc, deptname
  FROM employee_current
 WHERE sepdate IS NULL
 ORDER BY lastname, firstname, empno;

-- 3. All Employees: everyone, including separated
CREATE OR REPLACE VIEW report_all_employees AS
SELECT empno, lastname, firstname, gender, hiredate, sepdate,
       CASE WHEN sepdate IS NULL THEN 'Active' ELSE 'Separated' END AS status,
       jobdesc, deptname
  FROM employee_current
 ORDER BY lastname, firstname, empno;

-- 4. Employee Job History for one employee (contains salary: needs the job-history right)
CREATE OR REPLACE FUNCTION report_employee_job_history(p_empno VARCHAR)
RETURNS TABLE (start_date DATE, end_date DATE, jobcode VARCHAR, jobdesc VARCHAR,
               deptname VARCHAR, salary NUMERIC)
LANGUAGE sql STABLE AS $$
  SELECT t.start_date, t.end_date, t.jobcode, t.jobdesc, t.deptname, t.salary
    FROM employee_job_timeline t
    JOIN employee_active e ON e.empno = t.empno
   WHERE t.empno = p_empno
   ORDER BY t.start_date, t.jobcode;
$$;

-- shared input check for the three Top N reports
CREATE OR REPLACE FUNCTION report_check_args(p_from DATE, p_to DATE, p_top INT)
RETURNS VOID LANGUAGE plpgsql IMMUTABLE AS $$
BEGIN
  IF p_from IS NULL OR p_to IS NULL THEN RAISE EXCEPTION 'From date and To date are required'; END IF;
  IF p_from > p_to THEN RAISE EXCEPTION 'From date must not be after To date'; END IF;
  IF p_top IS NULL OR p_top < 1 THEN RAISE EXCEPTION 'Top N must be 1 or more'; END IF;
END $$;

-- 5. Top Customers by sales amount
CREATE OR REPLACE FUNCTION report_top_customers(p_from DATE, p_to DATE, p_top INT)
RETURNS TABLE (custno VARCHAR, custname VARCHAR, sales_count BIGINT, total_amount NUMERIC)
LANGUAGE plpgsql STABLE AS $$
BEGIN
  PERFORM report_check_args(p_from, p_to, p_top);
  RETURN QUERY
  SELECT c.custno, c.custname, COUNT(DISTINCT l.transno), COALESCE(SUM(l.line_amount), 0)
    FROM sales_line_amount l
    JOIN customer c ON c.custno = l.custno
   WHERE l.salesdate BETWEEN p_from AND p_to
   GROUP BY c.custno, c.custname
   ORDER BY 4 DESC, c.custno
   LIMIT p_top;
END $$;

-- 6. Top Products by sales amount (with quantity)
CREATE OR REPLACE FUNCTION report_top_products(p_from DATE, p_to DATE, p_top INT)
RETURNS TABLE (prodcode VARCHAR, description VARCHAR, total_quantity NUMERIC, total_amount NUMERIC)
LANGUAGE plpgsql STABLE AS $$
BEGIN
  PERFORM report_check_args(p_from, p_to, p_top);
  RETURN QUERY
  SELECT p.prodcode, p.description, SUM(l.quantity), COALESCE(SUM(l.line_amount), 0)
    FROM sales_line_amount l
    JOIN product p ON p.prodcode = l.prodcode
   WHERE l.salesdate BETWEEN p_from AND p_to
   GROUP BY p.prodcode, p.description
   ORDER BY 4 DESC, p.prodcode
   LIMIT p_top;
END $$;

-- 7. Top Sales: the biggest individual sales
CREATE OR REPLACE FUNCTION report_top_sales(p_from DATE, p_to DATE, p_top INT)
RETURNS TABLE (transno VARCHAR, salesdate DATE, custno VARCHAR, custname VARCHAR,
               empno VARCHAR, total_amount NUMERIC)
LANGUAGE plpgsql STABLE AS $$
BEGIN
  PERFORM report_check_args(p_from, p_to, p_top);
  RETURN QUERY
  SELECT t.transno, t.salesdate, t.custno, c.custname, t.empno, t.total_amount
    FROM sales_total t
    LEFT JOIN customer c ON c.custno = t.custno
   WHERE t.salesdate BETWEEN p_from AND p_to
   ORDER BY t.total_amount DESC, t.transno
   LIMIT p_top;
END $$;
