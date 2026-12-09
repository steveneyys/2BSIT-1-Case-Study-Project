# Fix: Audit Viewer "Internal server error"

Copy the two files over the repo (keep the folders), run `npm install && npm test`, restart the server and open the Audit Viewer as Superadmin.

## Suggested PR title
`S4-DEV-08: Fix audit viewer query (app_user column is role_code)`

## Cause
`src/repositories/auditRepo.js` read `app_user.role`, but the column is named `role_code` (migration 002). PostgreSQL rejected every audit list query, so the page showed "Internal server error". The unit tests use a stub database, so they could not catch a wrong column name.

## Change
- `auditRepo.js`: `u.role_code AS role`.
- `test/audit.test.js`: one added test that the query uses the real column names.

## How it was checked
Migrations 001 to 017 applied to a real PostgreSQL 16, then the app was started against it and the Superadmin signed in: `/api/audit` (no filters, every filter, page past the end, options) returns 200, the actor's name and role appear when the actor is a known account, and an Admin gets 403. The same run walked sales, lines, price-date confirmation, payments, balances, blocked delete, delete and restore of a line, and all seven reports: no 500 anywhere. 415 tests pass.
