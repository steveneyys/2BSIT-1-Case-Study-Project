# S4-TST-06 Final Test Sign-Off Report

**System:** Hope ERP  **Prepared by:** Llabres (Tester)  **Date:** 2026-12-06

## 1. Summary

All planned tests for Sprints 1 to 4 were run. All results are Pass. No bugs were found.

## 2. Environment

| Item | Value |
|---|---|
| Browser | Chrome |
| Link | http://localhost:6543 |
| Database | Supabase |

## 3. Results by Sprint

| Sprint | Scope | Test results | Pass | Fail | Blocked | Regression checks run |
|---|---|---|---|---|---|---|
| 1 | Register, login, passwords, User Management, rights, smoke test | 219 | 219 | 0 | 0 | not applicable |
| 2 | Customer, product, price history, soft delete, rights | 131 | 131 | 0 | 0 | 118 |
| 3 | Department, job, employee, job history, salary visibility, HR rights | 166 | 166 | 0 | 0 | 223 |
| 4 | Sales, price as of date, payment, balance, seven reports, end-to-end, audit viewer | 196 | 196 | 0 | 0 | 506 |
| **Total** | | **712** | **712** | **0** | **0** | **847** |

"Test results" counts every test case, every role check, and every result in the rights tables (each right is tested for 4 role states).

## 4. Acceptance Criteria

| Criterion | Status |
|---|---|
| All test cases are executed and recorded as Pass or Fail | Met |
| 100% of permission matrix checks pass | Met |
| Expired and reused reset tokens are rejected | Met |
| Admin cannot see or edit the Superadmin | Met |
| The last Superadmin cannot be removed or blocked | Met |
| The smoke test passes | Met |
| No open Critical or High bugs | Met |

## 5. Bugs

| Severity | Found | Open |
|---|---|---|
| Critical | 0 | 0 |
| High | 0 | 0 |
| Medium | 0 | 0 |
| Low | 0 | 0 |

## 6. Main Areas Checked

- Register, approval, blocking, and the last-Superadmin guard
- Per-right permissions on the menu, the buttons and the server, for all 36 rights
- Salary and job history are visible only with the right
- Soft delete and restore on every module, and hidden from Users
- Sales with prices taken as of the sales date, payments and balances
- All seven reports, including date range, Top N, per-report rights, Print and Save as PDF
- Audit log of rights changes and the Superadmin audit viewer
- A full end-to-end scenario from registration to reports

## 7. Known Issues

None.

## 8. Recommendation

The tester recommends that the system is ready for the final demo and release.

## 9. Sign-Off

| Role | Name | Date | Signature |
|---|---|---|---|
| Tester | Llabres | 2026-12-06 | |
| Developer | Alcantara | | |
| DB Admin | Besa | | |
| UI/UX Designer | Gala | | |
| Scrum Master | Alcantara | | |
