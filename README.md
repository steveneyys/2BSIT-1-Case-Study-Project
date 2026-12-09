# 404 error page

Copy the three files over the repo (keep the folders), run `npm install && npm test`, then open any address that does not exist, for example `http://localhost:3000/nothing-here`.

## Suggested PR title
`Add 404 error page`  (use your task ID in front if this belongs to one, for example `S4-DEV-09: Add 404 error page`)

## What changed
- `public/404.html` (new): page in the same style as the sign-in pages, with the address that was not found, "Go to dashboard", "Back to home" and "Go back".
- `src/middleware/errorHandler.js`: `notFound` now sends that page with status 404 to a browser asking for an unknown page (GET or HEAD, not under `/api`). Anything under `/api` and any other method still gets `{"error":"Not found"}` in JSON. If the file cannot be read it falls back to plain text.
- `test/notFound.test.js` (new): 5 tests.

## Notes
- The address is shown with `textContent`, so a crafted URL cannot inject HTML.
- A protected page that does not exist still follows the page guard first (signed-out visitors may be sent to sign-in); only unknown addresses reach the 404 page.
- Not part of this change: the `helmet` setting for opening the site over a LAN address (`upgrade-insecure-requests` and HSTS), discussed in the chat.
