---
name: django-migrations
description: Check that a Django model change and its migration are safe for a live PostgreSQL database with real data - locks, downtime, effect on existing rows, rollback. Use when a task changes a model, when a migration was generated, or when asked whether a migration is safe to run in production.
---

# Django migrations on live data

The live database has real rows and its own migration history. A migration that locks a busy table or rewrites rows can take the site down or lose data.

## Team rules

- Never hand-edit, squash, delete, rename or `--fake` an existing migration.
- Migration files gitignored in the repo? Never commit them; the server makes its own.
- Schema changes need a yes first. Unless told otherwise, **the owner runs `makemigrations` and `migrate`**. You explain; they run.

## Before the model change

Prefer additive changes. Ask before anything in the risky column.

| Safe | Risky: ask first |
| --- | --- |
| New table | Drop a field or table |
| New nullable field, or with `db_default` (Django 5+) | New `NOT NULL` field without a DB default |
| New index on a small table | Index on a big table (needs `AddIndexConcurrently`) |
| | Rename a field or table |
| | New FK or CHECK constraint on a big table |
| | `unique=True` on existing data, data migrations (`RunPython`) |

## Review a generated migration

1. Read the file, then get the real SQL: `python manage.py sqlmigrate <app> <number>`. The SQL is the truth. For example, `AlterField` on a FK can silently drop and re-add the constraint.
2. For each statement, ask:
   - **Lock**: does it take `ACCESS EXCLUSIVE` (most `ALTER TABLE`) on a busy table? A plain `CREATE INDEX` blocks writes.
   - **Old code**: does the running old version still work during deploy? Dropping a column the old code reads breaks it.
   - **Rows**: what happens to existing rows (backfill, default, deletion)? Is it reversible?
3. Safe patterns for the risky cases: `AddIndexConcurrently` / `RemoveIndexConcurrently` (with `atomic = False`), FK or CHECK as `NOT VALID` then `VALIDATE CONSTRAINT`, `db_default` for new `NOT NULL` columns, drops in two releases (stop using it, then drop), `lock_timeout` before locking statements, `RunPython` with a reverse function. These need a hand-written migration: explain it and let the owner decide.

## Tell the owner

One short block per migration: the app, what it does, what happens to existing rows, the lock risk, and the order to run things in. Then stop.
