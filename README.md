# Delete flow: Job History fit, price soft delete, "find what blocks the delete"

Suggested PR title: `FIX: soft-delete prices, blocker links on blocked deletes, Job History table fit`

## What changed
1. **Job History table** now uses the wide page layout (`main.page.wide`, no-wrap actions), so the Actions column is no longer cut off. Payments uses it too.
2. **Prices are soft deleted** (they already were `UPDATE ... is_deleted`, but deleted prices were never visible). Admins now see them as *Inactive* in the price history and can **Restore** them (`POST /api/products/:code/prices/:effdate/restore`, Admin only). The delete confirmation says so. No `DELETE FROM` exists anywhere.
3. **Blocked deletes list what is in the way.** When a soft delete is refused (customer, product, department, job, employee, sale), the dialog lists the blocking records as links (keys only, max 10 + "and N more"). Each link opens the page where it can be soft deleted:
   - prices -> `products.html?prices=CODE` (opens that product's price dialog)
   - sale lines -> `sale.html?transno=...`; sales -> `sales.html?search=...`; job history -> `job-history.html?empno=...`; payments -> `payments.html?search=...`
   Nothing is deleted automatically.
4. **Payments can be soft deleted** (Delete button, needs Edit Sale like recording one) and restored (Admin only). Without this, a sale with payments could never be deleted. Restoring under a deleted sale gives a clear message (migration 022 guard).

## Checks
- `node --test "test/*.test.js"`: 427 tests, all pass (new: blockers, payments delete/restore, price restore, rights matrix entries).
- Real PostgreSQL 16 with migrations 001-022: blocked product/sale deletes return links; price delete -> shows Inactive -> restore works; payment delete/restore works; `pricehist` row count unchanged (no hard delete). Browser check: Job History has no horizontal overflow at 1440px, blocker links render, `?prices=AK0001` opens the dialog.

## Notes
- Files are laid out as in the repo; copy over, then `npm install && npm test`. New files: `public/js/blockers.js`, `src/repositories/blockerRepo.js`, `src/services/blockers.js`, `test/blockers.test.js`.
- Based on `main` at 429becd. `public/css/app.css` may conflict with your "Fixed tables" commit: keep both, and make sure the line `.sales .actions, .employees .actions, .history .actions, .payments .actions { flex-wrap: nowrap; }` remains.
- Open decision: payments follow the Edit Sale right until a dedicated payment right exists.
