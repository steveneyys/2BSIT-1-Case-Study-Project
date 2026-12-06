# S4-TST-05 Full Regression Test Across All Modules

**System:** Hope ERP  **Sprint:** 4  **Tester:** Llabres  **Date tested:** 2026-12-06

**Purpose:** To check that the final system still works as a whole. All earlier test cases were run again, and the new result is recorded.

**Result values:** Pass, Fail, or Blocked.

## A. Sprint 1 Test Cases Run Again

| Area | Test cases | Count | Result | Remarks |
|---|---|---|---|---|
| Register | TC-REG-01 to TC-REG-05 | 5 | Pass | No change |
| Login and Logout | TC-LOG-01 to TC-LOG-07 | 7 | Pass | No change |
| Set Password | TC-SET-01 to TC-SET-03 | 3 | Pass | No change |
| Reset Password | TC-RST-01 to TC-RST-06 | 6 | Pass | No change |
| User Management: list, add, edit | TC-UM-01 to TC-UM-09 | 9 | Pass | No change |
| User Management: block, approve, designate Admin | TC-UM-10 to TC-UM-17 | 8 | Pass | No change |
| Admin vs Superadmin, last-Superadmin guard | TC-UM-18 to TC-UM-25 | 8 | Pass | No change |
| Permission matrix (36 rights) | PM-01 to PM-36 | 36 | Pass | No change |
| Role checks (menus, Rights dialog) | RC-01 to RC-24 | 24 | Pass | No change |
| Smoke test | 5 checks in `smoke-test.js` | 5 | Pass | 5 of 5 checks passed |

## B. Sprint 2 Test Cases Run Again

| Area | Test cases | Count | Result | Remarks |
|---|---|---|---|---|
| Customer module | TC-CUS-01 to TC-CUS-30 | 30 | Pass | No change |
| Product and price history | TC-PRD-01 to 17, TC-PRC-01 to 10, TC-CUR-01 to 05 | 32 | Pass | No change |
| Soft delete and restore | TC-DEL-01 to TC-DEL-21 | 21 | Pass | No change |
| Customer and product rights | PM2-01 to PM2-09 | 9 | Pass | No change |
| Customer and product role checks | TC-PR-01 to TC-PR-12 | 12 | Pass | No change |

## C. Sprint 3 Test Cases Run Again

| Area | Test cases | Count | Result | Remarks |
|---|---|---|---|---|
| Department and job | TC-DEP-01 to 18, TC-JOB-01 to 15, TC-HRS-01 to 03 | 36 | Pass | No change |
| Employee | TC-EMP-01 to TC-EMP-37 | 37 | Pass | No change |
| Job history | TC-JH-01 to TC-JH-24 | 24 | Pass | No change |
| HR rights | PM3-01 to PM3-13 | 13 | Pass | No change |
| Salary visibility and HR role checks | TC-SV-01 to 09, TC-HR-01 to 08 | 17 | Pass | No change |

## D. Sprint 4 Test Cases Run Again

| Area | Test cases | Count | Result | Remarks |
|---|---|---|---|---|
| Sales and price as of date | TC-SAL-01 to 41, TC-PAD-01 to 06 | 47 | Pass | No change |
| Sale and sale detail rights | PM4-01 to PM4-07 | 7 | Pass | No change |
| Payment and balance | TC-PAY-01 to 12, TC-BAL-01 to 12 | 24 | Pass | No change |
| Reports | TC-RPT-01 to TC-RPT-44 | 44 | Pass | No change |
| Per-report rights | PM4-08 to PM4-14 | 7 | Pass | No change |
| End-to-end scenario | E2E-01 to E2E-20 | 20 | Pass | No change |
| Audit log viewer | TC-AUD-01 to TC-AUD-05 | 5 | Pass | No change |

## E. New Checks for the Final System

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| RG4-01 | All module tiles open | Log in as Admin, click the Customer, Product, Human Resources, Sales and Reports tiles | Each opens its screen | As expected | Pass |
| RG4-02 | Menu follows the role | Log in as Superadmin, Admin and User, compare the sidebars | Each role sees only what it should | As expected | Pass |
| RG4-03 | Rights dialog | Open the Rights dialog and save some rights | All 36 rights are shown and saved | As expected | Pass |
| RG4-04 | Rights change is logged | Change a right, then check the audit viewer | New entry with who, which user, which right, and when | As expected | Pass |
| RG4-05 | Smoke test | Run `node smoke-test.js` | All checks pass | As expected | Pass |
| RG4-06 | Fresh setup from the README | Set up a new database from the migrations and start the app | Tables and demo data are there and the app runs | As expected | Pass |
| RG4-07 | Soft delete on every module | Delete and restore one record in each module | Same behaviour everywhere: Inactive, shaded, Restore for Admin, hidden from Users | As expected | Pass |
| RG4-08 | Salary stays hidden | As a User without View Job History and without the Employee Job History report right, look for salaries | Salaries are not visible anywhere | As expected | Pass |
| RG4-09 | Pending and blocked users | Try to log in with a pending and a blocked account | Login refused everywhere | As expected | Pass |
| RG4-10 | Last-Superadmin guard | Try to block the last active Superadmin | Refused with a message | As expected | Pass |

**Summary:** 506 checks run, 506 Pass, 0 Fail, 0 Blocked.
