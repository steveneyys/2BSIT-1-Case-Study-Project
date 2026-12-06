# S4-TST-02 Payment and Balance Tests

**System:** Hope ERP  **Sprint:** 4  **Tester:** Llabres  **Date tested:** 2026-12-06

**Status values:** Pass, Fail, or Blocked.

**Rule from the guide:** a payment (official receipt) is linked to one sale. Balance = sale total minus the payments made.

## A. Payments

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-PAY-01 | Open the payments of a sale | Click Payments on a sale (Admin) | List shows OR number, payment date and amount | As expected | Pass |
| TC-PAY-02 | Add a valid payment | Type a date and an amount, save | Payment is saved and shown in the list | As expected | Pass |
| TC-PAY-03 | OR number is unique | Add two payments one after the other | Each payment has its own OR number; a duplicate is not possible | As expected | Pass |
| TC-PAY-04 | Empty payment date | Leave the date blank, save | Error shown, nothing saved | As expected | Pass |
| TC-PAY-05 | Empty amount | Leave the amount blank, save | Error shown, nothing saved | As expected | Pass |
| TC-PAY-06 | Zero or negative amount | Type 0, then -50, save | Both are rejected with a clear message | As expected | Pass |
| TC-PAY-07 | Amount is not a number | Type "abc" as the amount, save | Rejected with a clear message | As expected | Pass |
| TC-PAY-08 | Amount too large | Type an amount above 99,999,999.99, or with more than 2 decimals | Clear error message, no server error | As expected | Pass |
| TC-PAY-09 | Payment more than the balance | Type an amount bigger than the remaining balance, save | Refused with a clear message | As expected | Pass |
| TC-PAY-10 | Payment on a deleted sale | Try to add a payment to a deleted sale | Refused, nothing saved | As expected | Pass |
| TC-PAY-11 | User without the Sales module | Log in as a User without it, paste the Payments URL | URL is denied | As expected | Pass |
| TC-PAY-12 | Add payment without login | Log out, then send an Add Payment request directly (F12 tools) | Request is refused, nothing is saved | As expected | Pass |

## B. Balance

| ID | Test Case | Steps | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| TC-BAL-01 | Sale with no payments | Open the balance of a sale with no payments | Balance equals the sale total | As expected | Pass |
| TC-BAL-02 | Partly paid sale | Total 100.00, add a payment of 40.00 | Balance shows 60.00 | As expected | Pass |
| TC-BAL-03 | Fully paid sale | Pay the rest of the balance | Balance shows 0.00 | As expected | Pass |
| TC-BAL-04 | Balance updates | Add a payment, then refresh the balance view | Balance shows the new value | As expected | Pass |
| TC-BAL-05 | Deleted sale is not counted | Delete a sale that has a balance | Its balance is left out of the totals | As expected | Pass |
| TC-BAL-06 | Balance per customer | Open the balance of a customer with several sales | Customer balance equals the sum of the balances of that customer's active sales | As expected | Pass |
| TC-BAL-07 | Customer with no sales | Look at the balance of a customer with no sales | Shows 0.00 or is not listed, no error | As expected | Pass |
| TC-BAL-08 | Check a demo sale by hand | Take a demo sale, calculate total minus payments by hand | Equals the balance on the screen | As expected | Pass |
| TC-BAL-09 | Matches the database view | Compare 3 balances on the screen with the payment balance view in the database | The numbers are the same | As expected | Pass |
| TC-BAL-10 | Old sale after a price change | Add a newer price, then open the balance of an older sale | Total and balance of the older sale do not change | As expected | Pass |
| TC-BAL-11 | Two decimals | Look at totals, payments and balances | All amounts are shown with 2 decimals | As expected | Pass |
| TC-BAL-12 | User without the Sales module | Log in as a User without it, paste the Balance URL | URL is denied | As expected | Pass |

**Summary:** 24 test cases, 24 Pass, 0 Fail, 0 Blocked.
