---
name: backend
description: How to write server-side code in any framework (Django, FastAPI, Flask, Laravel, Rails, Express, NestJS, Next.js API routes, Spring) - where code goes, thin handlers, reuse before writing, one rule in one place, authz on every query, fast queries, safe model changes. Use whenever writing or changing server code, even small changes - adding a field or column, a route, endpoint, controller, view, model, service, job, command, template or API.
---

# Backend

The project's own guides (`docs/developer.md`, `AGENTS.md`, `CLAUDE.md`) come first. Then read the stack note for this project's framework:

| Stack | Note |
| --- | --- |
| Django / DRF | `references/django.md` |
| FastAPI / Flask | `references/fastapi.md` |
| Laravel | `references/laravel.md` |
| Rails | `references/rails.md` |
| Node: Express, NestJS, Next.js | `references/node.md` |

Other stack? The rules below still hold; follow the framework's own conventions.

## Where code goes

| What | Where |
| --- | --- |
| Request handling (view, controller, route) | Handlers only: check access, parse input, call logic, return |
| Business rules | A service, helper, model method or domain module, where tests and other handlers can reach them |
| Reusable access checks | The project's existing mixins, middleware, guards, policies or decorators |
| Validation | Forms, serializers, schemas (Pydantic, Zod, form requests), at the boundary |
| Jobs & commands | The framework's job/command folder |
| Tests | Next to the project's existing tests, same layout |

**Search before you write.** Find how a sibling handler does access, validation and responses, and copy that idiom. Never define shared logic inside a handler file.

## Rules

- **One source of truth:** statuses, tiers, roles are an enum or constant declared once and imported. Never a bare string.
- **One rule, one place:** what a user may see, or when a record is "done", lives in one function or model property that every page, export and API reads. Client and staff views share the verdict; only wording differs.
- **Authz on every handler and query:** scope every query to the user (company, owner, tenant). An ID from the URL is never trusted alone; another tenant's ID gets 404. See `exarth-security:security-check`.
- **Explicit output:** serialize only listed fields; never dump a whole model that holds private data.
- **Fast queries:** no N+1 (eager-load relations), paginate every list, index what you filter on, every external HTTP/SMTP call has a timeout. Details: `performance`.
- **Money or messages:** actions that charge, pay or send are idempotent: a unique key, a status check inside a transaction, a row lock. A double click or a retry must not double up.
- **Secrets & PII:** from environment/config, never in code, logs, URLs, templates or error responses.

## Models & schema

- Only add: new tables, nullable columns. Rename, drop, NOT NULL on filled columns, new constraints, data migrations: ask first.
- Migrations: never hand-edit an applied one; the owner runs them on live. Rules and the safety review: `db-migrations`.

## Templates & frontend glue

- No inline JS handlers (`onclick=`) where a CSP is set; use the project's nonce'd script block or shared component.
- After changing a server-rendered template, compile or render it; a config check does not parse templates.
