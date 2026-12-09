# Fix: Sales and Employees tables cut off

Copy the three files over the repo (keep the folders) and hard-refresh the browser (Ctrl+F5). No server restart or database change is needed.

## Suggested PR title
`Fix: widen Sales and Employees tables so all columns fit`

## Cause
Both pages sat in a narrow content area (`main.page`, max 1200px), and the row buttons (Details, Balance, Edit, Delete) wrapped onto separate lines, which made each row tall and pushed the table past its box.

## Changes
- `public/sales.html`, `public/employees.html`: `<main class="page wide">`.
- `public/css/app.css`: `main.page.wide` uses the full window width; row actions stay on one line; slightly tighter cell padding on these two tables.
- The other pages are not changed. On a window narrower than the table (about 1200px), the table still scrolls sideways inside its box as before.

## Checked
In a browser with an Admin account, no horizontal scrolling at 1366px and 1800px wide; at 1024px the table scrolls inside its box. Tests: all pass.
