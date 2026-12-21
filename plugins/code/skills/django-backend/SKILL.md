---
name: django-backend
description: How to write Django and DRF code in team projects - where code goes, reusing mixins and helpers, one rule in one place, safe model and migration changes, fast queries, templates and CSP. Use when writing or changing Django views, models, services, templates, management commands or APIs.
---

# Django backend

The project's `docs/developer.md` and `AGENTS.md` come first; read them before writing code.

## Where code goes

| What | Where |
| --- | --- |
| Used by many apps | the shared core app |
| Views | `views.py`, views only |
| Mixins | `mixins.py`, never defined inside `views.py` |
| Helper functions | `helpers.py` (or `services.py`), never loose in `views.py` |
| Commands | `management/commands/` |
| Tests | the app's `tests/` package |

**Search before you write.** Find the permission mixins (staff, superuser, staff-or-owner) and helpers the app already uses and follow the same idiom, e.g. `class X(StaffMixin, PermissionMixin, View)`. Study a sibling view first.

**Thin views.** A view checks access, reads input through a form or serializer, calls a helper/service, and renders. Business rules live in helpers, services, model methods or managers, where tests and other views can reach them.

**DRF.** `ModelSerializer` for validation, explicit `fields` (never `__all__` on models with private data), permission classes on every viewset, querysets scoped to the user, pagination on every list.

## Rules

- **One source of truth:** statuses, tiers, roles are a `TextChoices`/enum/constant declared once. Never a bare string.
- **One rule, one place:** what a user may see or when a record is "done" lives in one helper or model property; every page, export and API reads it. Client and staff views share the same verdict, only wording differs.
- **Authz on every view and query:** filter querysets by the user's scope; non-staff hitting staff pages get 404. See `exarth-security:security-check`.
- **Fast queries:** no N+1 (`select_related` / `prefetch_related`), paginate lists, index fields you filter on, every external HTTP/SMTP call has a timeout. Judge performance on PostgreSQL even if local dev runs SQLite.
- **Double submit / retries:** money-moving or message-sending actions are idempotent (unique key, status check inside a transaction, `select_for_update`).
- **Secrets & PII:** settings via `django-environ`/`settings`, never in code, logs, URLs or templates.

## Models & migrations

- Only add: new tables, nullable fields. Renames, deletes, NOT NULL on filled columns, constraints or data migrations: ask first.
- Never hand-edit or commit migrations; the owner runs them. Full rules and the safety review: `django-migrations`.

## Templates

- `{# #}` is single-line only. Multi-line comments use `{% comment %}…{% endcomment %}`, or the text renders on the page (or breaks it).
- After changing a template, compile it (`get_template("x.html")`); `manage.py check` does not.
- No inline JS (`onclick=`, `onsubmit=`): CSP blocks it silently. Use a script block with the CSP nonce or the project's confirm-modal include.

## Performance work

Measured, one change at a time, keep or revert: `performance`.
