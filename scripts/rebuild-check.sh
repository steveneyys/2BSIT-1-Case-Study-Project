#!/usr/bin/env bash
# S4-DBA-06: rebuild the whole database from the migrations into an EMPTY database and check it.
# Usage: npm run db:rebuild-check -- <empty-database-url>
set -euo pipefail
TARGET="${1:?usage: npm run db:rebuild-check -- <empty-database-url>}"
cd "$(dirname "$0")/.."
case "$TARGET" in *supabase*) echo "Refusing: this looks like the live Supabase database."; exit 1;; esac
N=$(psql "$TARGET" -Atc "select count(*) from information_schema.tables where table_schema='public'")
[ "$N" = "0" ] || { echo "Refusing: target database is not empty ($N tables)."; exit 1; }
echo "== Applying all migrations to the empty database =="
DATABASE_URL="$TARGET" DATABASE_SSL=false node scripts/migrate.js
echo "== Checking row counts =="
DATABASE_URL="$TARGET" DATABASE_SSL=false node scripts/db-check.js
echo "== Rebuild finished. Now compare the object counts with the live database. =="
