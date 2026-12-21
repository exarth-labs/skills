---
name: db-migrations
description: Check that a schema change and its migration are safe for a live database with real data (PostgreSQL or MySQL) - locks, downtime, old code still running, effect on existing rows, rollback. Works for Django, Alembic, Laravel, Rails, Prisma, TypeORM, Knex, Flyway. Use whenever a task changes a model or schema, a migration was generated, or someone asks if a migration is safe for production.
---

# Database migrations on live data

The live database has real rows and its own migration history. A migration that locks a busy table or rewrites rows can take the site down or lose data.

## Team rules

- Never hand-edit, squash, delete, rename or fake an **applied** migration. A mistake gets a new migration.
- If the repo gitignores migrations (the server keeps its own), never commit them.
- Schema changes need a yes first. Unless told otherwise, **the owner runs the migration**. You explain; they run.

## Before the model change

| Safe | Risky: ask first |
| --- | --- |
| New table | Drop a column or table |
| New nullable column, or one with a DB-level default | New `NOT NULL` column without a DB default |
| Index on a small table | Index on a big table (build it concurrently / online) |
| | Rename a column or table |
| | New foreign key or CHECK on a big table |
| | Unique constraint on existing data; data migrations |

Safe here means low lock risk; every schema change still needs the owner's yes first (Team rules).

## Review a migration

1. **Get the real SQL.** The SQL is the truth; the ORM operation can hide a drop-and-recreate. (`RunPython` data migrations produce no SQL in `sqlmigrate`; read the code and dry-run it.)

| Tool | Show SQL |
| --- | --- |
| Django | `manage.py sqlmigrate <app> <number>` |
| Alembic | `alembic upgrade <rev> --sql` |
| Laravel | `php artisan migrate --pretend` |
| Rails | read the migration; `strong_migrations` flags unsafe ones |
| Prisma | the generated `migration.sql` |
| TypeORM / Knex / Flyway | the generated or written SQL file |

2. **For each statement ask:**
   - **Lock:** does it lock a busy table for writes or reads (most `ALTER TABLE`, a plain `CREATE INDEX`)? How long, on how many rows?
   - **Old code:** during deploy the old version still runs. Does it break if a column it reads is dropped or renamed?
   - **Rows:** what happens to existing rows (backfill, default, deletion)? Can it be reversed?

3. **Safe patterns:**

| Need | Pattern |
| --- | --- |
| Index on a big table | PostgreSQL `CREATE INDEX CONCURRENTLY` (outside a transaction; Django `AddIndexConcurrently` in a migration with `atomic = False`); MySQL/InnoDB: request `ALGORITHM=INPLACE, LOCK=NONE` so it errors instead of silently locking |
| FK or CHECK on a big table | PostgreSQL: add `NOT VALID`, then `VALIDATE CONSTRAINT` |
| New required column | Add nullable (or with a DB default) → backfill in batches → set `NOT NULL` |
| Unique on existing data | Add nullable → backfill unique values → build unique index concurrently → constrain |
| Drop or rename | Two releases: stop using it in code, deploy, then drop |
| Any locking statement | Fail fast instead of queueing every query: PostgreSQL `SET lock_timeout`, MySQL `SET SESSION lock_wait_timeout` |
| Data migration | Batches, a reverse step, and a dry run first |

**Caveats that bite:**

- `CREATE INDEX CONCURRENTLY` leaves an `INVALID` index if it fails (drop and retry, or `REINDEX INDEX CONCURRENTLY`); it does not support partitioned tables (build each partition concurrently, then create the partitioned index non-concurrently). MySQL online DDL still takes a brief metadata lock and can lag replicas; check for long-running transactions first.
- PostgreSQL `SET NOT NULL` scans the table under an `ACCESS EXCLUSIVE` lock. To skip the scan, add a `CHECK (col IS NOT NULL)` as `NOT VALID`, validate it, then set `NOT NULL` (`django.contrib.postgres.operations`: `AddConstraintNotValid` in one migration, then `ValidateConstraint` in a separate migration; Django 4.0+, PostgreSQL only).

These patterns usually need a hand-written or split migration. In Django: `SeparateDatabaseAndState` pairs a state operation with a different database operation (e.g. a concurrent index); `db_default` (Django 5+) sets a database-level default and `makemigrations` detects it. Explain the choice and let the owner decide.

## Tell the owner

One short block per migration: what it does, what happens to existing rows, the lock risk, the order to run things in. Then stop.
