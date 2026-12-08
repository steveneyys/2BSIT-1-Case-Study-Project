# HOPE, Inc. ERP: Database Guide

PostgreSQL on Supabase. Every change to the database is a numbered file in `db/migrations/`.
Never edit the live database by hand: add a new migration instead.

## Commands

| Command | What it does |
|---|---|
| `npm run db:ping` | Checks that the app can reach the database |
| `npm run migrate` | Applies every migration not yet applied, in order, one transaction each |
| `npm run db:check` | Compares row counts with the expected numbers |
| `npm run seed:superadmins` | Creates the Superadmin accounts and prints their set-password links |
| `npm run db:backup` | Saves a backup to `backups/hope-YYYYMMDD-HHMMSS.dump` |
| `npm run db:restore -- <file> <target-url>` | Restores a backup into an EMPTY database (refuses a non-empty one) |
| `npm run db:rebuild-check -- <empty-url>` | Rebuilds the whole database from the migrations and checks it |

## Rules every table follows

- **Soft delete:** rows are never removed. `is_deleted = TRUE` hides them. Hard `DELETE` and `TRUNCATE` are refused.
- **Delete checks:** a parent cannot be deleted while it has active children (for example a sale with details or payments).
- **Parent checks:** a child cannot be added or restored under a deleted parent (for example a payment under a deleted sale).
- **Stamp:** every row keeps its latest action, who did it and when.
- **Audit log:** `audit_log` is append-only and records every add, edit, delete and restore.
- **Who did it:** the app calls `set_audit_user(email)` at the start of each transaction so the audit log shows the real user.
- **Active views:** `<table>_active` shows only rows that are not deleted.

## For Developers: read-only views and functions

| Name | Use |
|---|---|
| `<table>_active` | Active rows of any table |
| `employee_current` | Active employees with today's job and department (no salary) |
| `employee_job_timeline` | Job history with dates, job, department and salary (needs the job-history right) |
| `price_as_of(prodcode, date)`, `products_priced_as_of(date)` | Price in force on a date |
| `sales_line_amount`, `sales_total` | Line amounts and sale totals |
| `sales_balance`, `customer_balance` | Paid, balance and payment status |
| `report_product_master`, `report_active_employees`, `report_all_employees` | Reports with no input |
| `report_top_customers(from,to,n)`, `report_top_products(from,to,n)`, `report_top_sales(from,to,n)` | Top N reports |
| `report_employee_job_history(empno)` | One employee's job history |
| `audit_log_search(from,to,table,action,by,key,limit,offset)` | Audit log with filters |

## Backup and restore

1. `npm run db:backup` writes a dump of the `public` schema.
2. Create an empty database, then `npm run db:restore -- backups/<file>.dump <target-url>`.
3. Run `npm run db:check` against the restored database.
Backup files are kept out of git (`backups/` is ignored).

## Rebuild from migrations

1. Create an empty database.
2. `npm run db:rebuild-check -- <empty-url>` applies every migration and prints the row counts.
3. Compare object counts with the live database using the signature query in the S4-DBA-06 pull request.

## Demo data

Rows with codes starting `D` (customers D0001-D0010, products DM0001-DM0008, jobs DJ01-DJ03,
departments DX1-DX2, employees DE001-DE010) are demo rows loaded by migrations as user `demo-seed`.

## Migration list

| File | Purpose |
|---|---|
| 001_hope_base.sql | Hope, Inc. Database  |
| 002_users_rights.sql | S1-DBA-03: users, roles, modules, rights catalogue, user permissions |
| 003_password_token.sql | S1-DBA-04: one-time tokens for "reset password" and "set first password" |
| 004_seed_reference.sql | S1-DBA-05 (part 1): reference data. Safe to re-run: every insert skips rows that exist. |
| 005_audit_user.sql | S1-DBA-06: make audit_user() record the logged-in user reliably. |
| 006_email_verification.sql | ALTER TABLE app_user |
| 007_customer_product_indexes.sql | S2-DBA-01: indexes for the Customer and Product list screens (search, filter, sort). |
| 008_price_as_of.sql | S2-DBA-02: "what was the price on this date?" |
| 009_customer_product_validation.sql | S2-DBA-03: validation rules for customer and product. |
| 010_parent_delete_checks.sql | S2-DBA-04: child-record rules for customer and product. |
| 011_demo_customer_product.sql | S2-DBA-05: demo data for the Customer, Product and Price History screens. |
| 012_employee_job_views.sql | S3-DBA-01: employee views for the HR screens and reports. |
| 013_jobhistory_validation.sql | S3-DBA-02: job history validation. |
| 014_app_user_employee.sql | S3-DBA-03: link a login account to an employee. |
| 015_hr_parent_checks.sql | S3-DBA-04: child-record rules for employee, department and job. |
| 016_demo_hr.sql | S3-DBA-05: demo data for the HR screens (departments, jobs, employees, job history). |
| 017_hr_indexes.sql | S3-DBA-06 (part 1): indexes for the HR screens and for the delete checks. |
| 018_sales_totals.sql | S4-DBA-01: sales line amounts and sale totals. |
| 019_payment_balance.sql | S4-DBA-02: payment balance per sale and per customer. |
| 020_report_queries.sql | S4-DBA-03: report queries for the seven reports in the Student Guide (section 3.7). |
| 021_audit_log_query.sql | S4-DBA-04: audit log search with filters, plus indexes so it stays fast as the log grows. |
| 022_payment_parent_check.sql | S4-DBA-05: a payment cannot be added to, or restored under, a deleted sale. |
