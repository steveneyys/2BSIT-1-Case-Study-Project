# S4-TST-04 End-to-End Test

**System:** Hope ERP  **Sprint:** 4  **Tester:** Llabres  **Date tested:** 2026-12-06

**Status values:** Pass, Fail, or Blocked.

**Scenario:** one new user goes through the whole system: register, approval, rights, login, a sale, payments and reports. The steps are run in order, and each step uses the result of the one before.

## A. Full Scenario

| ID | Step | What to do | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| E2E-01 | Register | Register a new user | Account is created as pending | As expected | Pass |
| E2E-02 | Pending user cannot log in | Try to log in with the new account | Login is refused | As expected | Pass |
| E2E-03 | Superadmin sees the new user | Log in as Superadmin, open User Management | New user is listed as Pending | As expected | Pass |
| E2E-04 | Approve | Approve the new user | Status changes to Approved | As expected | Pass |
| E2E-05 | First login | Open the one-time set-password link, set a password, log in | Login works; no modules are available yet | As expected | Pass |
| E2E-06 | Assign rights | As Admin, open the Rights dialog for the new user and tick the Customer and Sales modules, Add Sale, Add Sale Detail, View Sale Detail, and the Top Sales report | Rights are saved | As expected | Pass |
| E2E-07 | Rights change is logged | Check audit_log or the audit viewer | A new entry shows who changed which right, for which user, and when | As expected | Pass |
| E2E-08 | Menu follows the rights | Log in again as the new user | Only the granted modules are available | As expected | Pass |
| E2E-09 | Create a sale | As the new user, click + New Sale, choose a customer and a salesperson, save | Sale is created with an automatic transaction number | As expected | Pass |
| E2E-10 | Add lines | Add two product lines | Unit prices are filled in as of the sales date, line totals and sale total are correct | As expected | Pass |
| E2E-11 | Partial payment | As Admin, record a payment smaller than the total | Balance equals total minus the payment | As expected | Pass |
| E2E-12 | Final payment | Record the rest of the balance | Balance shows 0.00 | As expected | Pass |
| E2E-13 | Granted report | As the new user, open Top Sales for a range that includes the sale | The new sale is listed with the right total | As expected | Pass |
| E2E-14 | Report that was not granted | As the new user, open a report that was not granted | Denied | As expected | Pass |
| E2E-15 | Other reports | As Admin, run Top Customers and Top Products for the same range | The new sale is included and the two totals agree | As expected | Pass |
| E2E-16 | Print and PDF | Click Print and Save as PDF on one report | Both work | As expected | Pass |
| E2E-17 | Delete and restore | As Admin, delete the test sale, check the reports, then restore it | Sale disappears from the reports and the user's list after the delete, and comes back after the restore | As expected | Pass |
| E2E-18 | Audit trail | As Superadmin, open the audit viewer | Entries show the rights change, the sale, the payments, the delete and the restore, with user and time | As expected | Pass |
| E2E-19 | Block the user | As Admin, block the new user, then try an action as that user | Next request is refused | As expected | Pass |
| E2E-20 | Clean up | Unblock or remove the test data as agreed with the team | Demo data is back to normal | As expected | Pass |

## B. Audit Log Viewer

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-AUD-01 | Viewer opens for Superadmin | Log in as Superadmin, open the audit viewer | Log entries are listed | As expected | Pass |
| TC-AUD-02 | Admin and User cannot open it | Log in as Admin, then as User, look at the menu and paste the viewer URL | Menu item is not shown and the URL is denied | As expected | Pass |
| TC-AUD-03 | Filter by user | Choose one user in the filter | Only that user's entries are shown | As expected | Pass |
| TC-AUD-04 | Filter by date range | Choose a From and a To date | Only entries in that range are shown | As expected | Pass |
| TC-AUD-05 | Entry content | Open any entry | It shows who did it, what was done, and when | As expected | Pass |

**Summary:** 25 test cases (20 end-to-end steps, 5 audit viewer), 25 Pass, 0 Fail, 0 Blocked.
