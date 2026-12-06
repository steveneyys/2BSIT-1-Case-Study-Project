# S4-TST-03 Report Tests: All Seven Reports

**System:** Hope ERP  **Sprint:** 4  **Tester:** Llabres  **Date tested:** 2026-12-06

**Status values:** Pass, Fail, or Blocked.

**Reports tested (7):** Top Customers, Product Master List, Top Products, Active Employees, All Employees, Employee Job History, Top Sales.

## A. General

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-01 | Reports module opens (Admin) | Log in as Admin, open Reports | All seven reports are listed | As expected | Pass |
| TC-RPT-02 | Superadmin sees all reports | Log in as Superadmin, open Reports | All seven reports are listed | As expected | Pass |
| TC-RPT-03 | User sees only granted reports | Grant two reports to a User, log in as that User | Only those two reports are listed | As expected | Pass |
| TC-RPT-04 | User with no report rights | Set the User to None, log in | No Reports menu or no reports to open | As expected | Pass |
| TC-RPT-05 | Report that was not granted | As the User, paste the URL of a report that was not granted | URL is denied | As expected | Pass |

## B. Product Master List

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-06 | Active products with current price | Open the report | Only active products are shown, each with its current price | As expected | Pass |
| TC-RPT-07 | Deleted product | Delete a product, open the report again | The deleted product is not shown | As expected | Pass |
| TC-RPT-08 | Product with no price | Look at a product that has no price | Current price shows "—" | As expected | Pass |

## C. Top Customers

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-09 | Inputs are shown | Open the report | From date, To date and Top N fields are shown | As expected | Pass |
| TC-RPT-10 | Top N limits the rows | Type Top N = 3 | At most 3 customers are shown | As expected | Pass |
| TC-RPT-11 | Sorted by total sales | Look at the order of the rows | Highest total sales first | As expected | Pass |
| TC-RPT-12 | Boundary dates are included | Use a range that starts and ends on days with sales | Sales on the From and To dates are included | As expected | Pass |
| TC-RPT-13 | Sales outside the range | Look at sales dated before From and after To | They are not counted | As expected | Pass |
| TC-RPT-14 | Deleted sales | Delete a sale, run the report again | The deleted sale is not counted | As expected | Pass |
| TC-RPT-15 | From date after To date | Type a From date later than the To date | Clear error message | As expected | Pass |
| TC-RPT-16 | Invalid Top N | Type 0, -3 and "abc" as Top N | All are rejected with a clear message | As expected | Pass |
| TC-RPT-17 | No sales in the range | Use a range with no sales | Empty report with a message, no error | As expected | Pass |
| TC-RPT-18 | Top N bigger than the rows | Type Top N = 500 | All customers are shown, no error | As expected | Pass |

## D. Top Products

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-19 | Quantity and amount | Open the report, check one product by hand | Quantity and amount are correct (amount = quantity x price on the sale date) | As expected | Pass |
| TC-RPT-20 | Sorted by amount | Look at the order of the rows | Highest amount first | As expected | Pass |
| TC-RPT-21 | Top N limits the rows | Type Top N = 2 | At most 2 products are shown | As expected | Pass |
| TC-RPT-22 | Date range filter | Change the From and To dates | Rows and numbers change to match the range | As expected | Pass |
| TC-RPT-23 | No sales in the range | Use a range with no sales | Empty report with a message, no error | As expected | Pass |

## E. Top Sales

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-24 | Largest sales first | Open the report | Sales are shown largest first, with date, customer and total | As expected | Pass |
| TC-RPT-25 | Top N limits the rows | Type Top N = 3 | At most 3 sales are shown | As expected | Pass |
| TC-RPT-26 | Date range filter | Change the From and To dates | Only sales in the range are shown | As expected | Pass |
| TC-RPT-27 | Deleted sales | Delete a sale, run the report again | The deleted sale is not shown | As expected | Pass |
| TC-RPT-28 | No sales in the range | Use a range with no sales | Empty report with a message, no error | As expected | Pass |

## F. Active Employees

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-29 | Only employees without a separation date | Open the report | Only employees with no separation date are shown | As expected | Pass |
| TC-RPT-30 | Separated employees | Add a separation date to an employee, run the report again | That employee is no longer shown | As expected | Pass |
| TC-RPT-31 | Deleted employees | Delete an employee, run the report again | The deleted employee is not shown | As expected | Pass |

## G. All Employees

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-32 | Includes separated employees | Open the report | Everyone is shown, with the separation date where there is one | As expected | Pass |
| TC-RPT-33 | Deleted employees | Delete an employee, run the report again | The deleted employee is not shown | As expected | Pass |

## H. Employee Job History

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-34 | Choose an employee | Choose an employee and run the report | Job history is shown with job, department, effective date and salary | As expected | Pass |
| TC-RPT-35 | Order of the rows | Look at the order of the rows | Rows are in order of effective date | As expected | Pass |
| TC-RPT-36 | Employee with no history | Choose an employee with no job history | Clear message, no error | As expected | Pass |
| TC-RPT-37 | Salary needs the report right | Log in as a User without the Employee Job History right | The report is not available, so no salary is shown | As expected | Pass |

## I. Cross-Checks

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-38 | Reports agree with each other | Run Top Products and Top Customers for the same range with a large Top N, and add up each total | Both totals are equal and equal the sum of the active sales | As expected | Pass |
| TC-RPT-39 | Delete and restore a sale | Delete a sale, run the reports, restore the sale, run them again | Reports drop the sale after the delete and show it again after the restore | As expected | Pass |

## J. Print and Save as PDF

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-40 | Print button | Click Print on each of the seven reports | A print view opens for every report | As expected | Pass |
| TC-RPT-41 | Save as PDF | Click Save as PDF on each of the seven reports | A PDF is created for every report | As expected | Pass |
| TC-RPT-42 | Content of the print and the PDF | Open a printed view and a PDF | Title, chosen filters and all rows are shown, and the menu and buttons are not | As expected | Pass |

## K. Safety

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-RPT-43 | Text in the Top N field | Type `5; DROP TABLE sales` in Top N | Rejected with a clear message, no error page, no data is changed | As expected | Pass |
| TC-RPT-44 | Report request without login | Log out, then send a report request directly (F12 tools or pasted URL) | Request is refused | As expected | Pass |

## L. Per-Report Rights

Round 1: User set to None with the Reports module ticked ("right NOT ticked"). Round 2: User set to All ("right ticked"). Each result covers 3 checks: menu, button and server.

| ID | Module | Right | Superadmin (Allowed) | Admin (Allowed) | User, right NOT ticked (Denied) | User, right ticked (Allowed) |
|---|---|---|---|---|---|---|
| PM4-08 | Reports | Report: Top Customers | Pass | Pass | Pass | Pass |
| PM4-09 | Reports | Report: Product Master List | Pass | Pass | Pass | Pass |
| PM4-10 | Reports | Report: Top Products | Pass | Pass | Pass | Pass |
| PM4-11 | Reports | Report: Active Employees | Pass | Pass | Pass | Pass |
| PM4-12 | Reports | Report: All Employees | Pass | Pass | Pass | Pass |
| PM4-13 | Reports | Report: Employee Job History | Pass | Pass | Pass | Pass |
| PM4-14 | Reports | Report: Top Sales | Pass | Pass | Pass | Pass |

**Rights summary:** 7 rights x 4 = 28 results, 28 Pass, 0 Fail, 0 Blocked.

**Summary:** 44 test cases, 44 Pass, 0 Fail, 0 Blocked, plus the rights table (28 Pass).
