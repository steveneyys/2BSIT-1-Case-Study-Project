# S4-TST-01 Test Cases: Sales Transaction and Price as of Date

**System:** Hope ERP  **Sprint:** 4  **Tester:** Llabres  **Date tested:** 2026-12-06

**Status values:** Pass, Fail, or Blocked.

**Rule from the guide:** a sale is a header (one row) plus detail lines (one row per product). The unit price of each line is the price from the price history that was valid on the sales date.

## A. Sales List and Views

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-SAL-01 | Sales list opens (Admin) | Log in as Admin, open Sales Management | List shows transaction number, date, customer, salesperson, Total, and a + New Sale button | As expected | Pass |
| TC-SAL-02 | Total is calculated from the lines | Compare a sale's Total with the sum of its line totals | Both are equal | As expected | Pass |
| TC-SAL-03 | Deleted sale in the list | Look at a deleted sale (Admin) | Row is shaded and the Total shows $0.00 | As expected | Pass |
| TC-SAL-04 | Admin sees tabs, Status and Stamp | Log in as Admin, look at the list | Active / Inactive / All tabs with counts; Status and Stamp columns | As expected | Pass |
| TC-SAL-05 | User view is limited | Log in as an approved User with the Sales module | Only active sales; no tabs, no Status or Stamp columns | As expected | Pass |
| TC-SAL-06 | User without the Sales module | Log in as a User without it, look at the menu, then paste the Sales URL | Menu item is not shown and the URL is denied | As expected | Pass |
| TC-SAL-07 | Search by transaction number | Type a transaction number | Matching sale is shown | As expected | Pass |
| TC-SAL-08 | Search by customer name | Type part of a customer name | Only that customer's sales are shown | As expected | Pass |
| TC-SAL-09 | Search with no match | Type text that matches nothing | Empty list or a "no results" message, no error | As expected | Pass |
| TC-SAL-10 | User cannot find a deleted sale | Log in as a User, search a deleted sale | Sale is not found | As expected | Pass |

## B. New Sale Header

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-SAL-11 | Transaction number is automatic | Click + New Sale, look at the transaction number | Number is filled in by the system and cannot be edited | As expected | Pass |
| TC-SAL-12 | Two sales never share a number | Save two new sales one after the other | The two sales have different numbers | As expected | Pass |
| TC-SAL-13 | Customer drop-down | Open the customer drop-down | Customers from the customer list are shown | As expected | Pass |
| TC-SAL-14 | Salesperson drop-down | Open the employee drop-down | Employees from the employee list are shown | As expected | Pass |
| TC-SAL-15 | Deleted customer is not offered | Delete a customer, then open the customer drop-down | The deleted customer is not in the list | As expected | Pass |
| TC-SAL-16 | Unknown customer on the server | Send a direct request with a customer number that does not exist (F12 tools) | Server refuses it, nothing is saved | As expected | Pass |
| TC-SAL-17 | Sales date | Choose a sales date, then try an invalid date | Valid date is saved; invalid date is rejected with a clear message | As expected | Pass |
| TC-SAL-18 | Save a valid header | Choose a customer, a salesperson and a date, save | Sale is created as Active, Stamp shows CREATED | As expected | Pass |
| TC-SAL-19 | Save without a customer | Leave the customer empty, save | Error shown, no sale created | As expected | Pass |
| TC-SAL-20 | Edit the header | Change the customer or date of a sale, save | Change is saved, Stamp shows EDITED, transaction number is unchanged | As expected | Pass |

## C. Sale Details (Line Items)

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-SAL-21 | Open the details of a sale | Click Details on a sale (Admin) | Lines show product, quantity, unit price and line total (quantity x unit price) | As expected | Pass |
| TC-SAL-22 | Add a line | Choose a product, type a quantity, save | Line is saved and the unit price is filled in from the price history as of the sales date | As expected | Pass |
| TC-SAL-23 | Totals update | Add a line, look at the line total and the sale total | Both are updated and correct | As expected | Pass |
| TC-SAL-24 | Empty quantity | Leave the quantity blank, save | Error shown, nothing saved | As expected | Pass |
| TC-SAL-25 | Negative quantity | Type -5 as the quantity, save | Rejected with a clear message | As expected | Pass |
| TC-SAL-26 | Quantity is not a number | Type "abc" as the quantity, save | Rejected with a clear message | As expected | Pass |
| TC-SAL-27 | Same product twice | Add a product that is already on the sale | Rejected with a clear message (one line per product) | As expected | Pass |
| TC-SAL-28 | Product with no price on the sales date | Add a product that has no price on that date | Clear message, line is not added | As expected | Pass |
| TC-SAL-29 | Edit a line | Change the quantity of a line, save | Saved, line total and sale total are recalculated | As expected | Pass |
| TC-SAL-30 | Delete a line | Click Delete on a line, confirm | Line is removed and the totals are updated | As expected | Pass |
| TC-SAL-31 | User view of the details | Log in as a User with View Sale Detail, open the details | Lines and totals are shown, without the admin-only columns | As expected | Pass |

## D. Price as of the Sales Date

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-PAD-01 | Sale between two price dates | Use a product with prices on two dates, and a sale dated in between | The older price is used | As expected | Pass |
| TC-PAD-02 | Sale after the newest price | Use a sale dated after the newest price date | The newest price is used | As expected | Pass |
| TC-PAD-03 | Sale before the first price | Use a sale dated before the first price date | No price is found, clear message | As expected | Pass |
| TC-PAD-04 | Future price is not used | Add a price with a future effective date, then add the product to a sale dated today | The future price is not used | As expected | Pass |
| TC-PAD-05 | Old sale keeps its price | Add a newer price, then open an older sale | The older sale still shows its old unit price and total | As expected | Pass |
| TC-PAD-06 | Deleted price is ignored | Delete the newest price, then add the product to a sale | The previous price is used | As expected | Pass |

## E. Delete and Restore

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-SAL-32 | Delete asks for confirmation | Click Delete on a sale | A confirm message is shown | As expected | Pass |
| TC-SAL-33 | Delete is a soft delete | Confirm the delete, then check the row | Status Inactive, row shaded, Stamp DELETED, and the row is still in the database | As expected | Pass |
| TC-SAL-34 | Deleted sale is not counted | Delete a sale, then look at its Total, the balances and the reports | Total shows $0.00 and the sale is left out of balances and reports | As expected | Pass |
| TC-SAL-35 | User cannot see a deleted sale | Log in as a User, look at the list and search | Sale is not shown or found | As expected | Pass |
| TC-SAL-36 | Restore a sale | Click Restore on the deleted sale | Sale is Active again and its Total is back | As expected | Pass |
| TC-SAL-37 | Delete rule for sales with lines or payments | Delete a sale that has lines or payments | Follows the delete rule set by the DB Admin, no orphan lines or payments are left | As expected | Pass |
| TC-SAL-38 | Delete without the right on the server | As a User without Delete Sale, send a direct delete request (F12 tools) | Server refuses it, sale stays Active | As expected | Pass |

## F. Sale and Sale Detail Rights

Round 1: User set to None with the Sales module ticked ("right NOT ticked"). Round 2: User set to All ("right ticked"). Each result covers 3 checks: menu, button and server.

| ID | Module | Right | Superadmin (Allowed) | Admin (Allowed) | User, right NOT ticked (Denied) | User, right ticked (Allowed) |
|---|---|---|---|---|---|---|
| PM4-01 | Sales | Add Sale | Pass | Pass | Pass | Pass |
| PM4-02 | Sales | Edit Sale | Pass | Pass | Pass | Pass |
| PM4-03 | Sales | Delete Sale | Pass | Pass | Pass | Pass |
| PM4-04 | Sales | View Sale Detail | Pass | Pass | Pass | Pass |
| PM4-05 | Sales | Add Sale Detail | Pass | Pass | Pass | Pass |
| PM4-06 | Sales | Edit Sale Detail | Pass | Pass | Pass | Pass |
| PM4-07 | Sales | Delete Sale Detail | Pass | Pass | Pass | Pass |

**Rights summary:** 7 rights x 4 = 28 results, 28 Pass, 0 Fail, 0 Blocked.

## G. Safety

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-SAL-39 | Add or Edit without login | Log out, then send an Add or Edit request directly (F12 tools) | Request is refused, nothing is saved | As expected | Pass |
| TC-SAL-40 | Bad quantity on the server | Send a direct request with a negative or text quantity | Server refuses it, nothing is saved | As expected | Pass |
| TC-SAL-41 | Unknown product on the server | Send a direct request with a product code that does not exist | Server refuses it, nothing is saved | As expected | Pass |

**Summary:** 47 test cases (41 sales, 6 price as of date), 47 Pass, 0 Fail, 0 Blocked, plus the rights table (28 Pass).
