# Hope, Inc. ERP

**Section:** 2BSIT-1
**Subject:** Information Management

## Project Description

Hope, Inc. ERP is a web-based enterprise resource planning system built as the case study project for Information Management. It replaces the paper and spreadsheet records of a small trading company with one shared system for its sales, customers, products and human resources data. Staff sign in with an email and password or with Google, and every screen and every action is limited by the rights an administrator gives to that person's role.

The system covers the day-to-day work of the company. Users can record sales with their line items, take payments, and see the balance of each sale and each customer. They can maintain the customer and product lists together with each product's price history, and manage departments, jobs, employees and each employee's job history. A reports section produces the product master, employee, job history, top customer, top product and top sales reports. Nothing is ever hard deleted: records are marked Inactive, blocked deletes show which linked records must be handled first, and an Admin can restore a record. An audit viewer shows who changed what and when.

The application is built with Node.js 20 and Express 4 on a PostgreSQL database hosted on Supabase, with a plain HTML, CSS and JavaScript front end. Database triggers protect the data (they block deleting a record that still has active children and record the user behind each change), and an automated test suite covers the services, the rights matrix and the database layer. The work was planned and delivered in sprints by a five-role Scrum team, with one branch per role and one pull request per task.

## Team Members

| Member | Role |
|---|---|
| Steven Ace Alcantara | Developer, Scrum Master |
| Lem Llabres | Tester |
| Matthew Ben Anthony Besa | Database Administrator |
| Dan Gala | UI/UX Designer |

## Tech Stack

- Node.js 20, Express 4
- PostgreSQL (Supabase)
- HTML, CSS and JavaScript (no framework)
- `node:test` for automated tests

## Getting Started

1. Install dependencies: `npm install`
2. Copy `.env.example` to `.env` and fill in the database URL and session secret.
3. Apply the database migrations: `npm run migrate`
4. Start the server: `npm start` (or `npm run dev` to restart on changes)
5. Run the tests: `npm test`

## Repository Rules

- One branch per role; a pull request to `main` for each task.
- Pull request titles use the format `TASK-ID: short description`.
- No new branches and no force pushes.
