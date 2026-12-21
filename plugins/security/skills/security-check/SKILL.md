---
name: security-check
description: Security as part of every change - authorization on every view and query, input validation, no secrets or PII leaks, OWASP checks, external-call timeouts, and the project's pentest harness. Use when building or reviewing any feature, endpoint, form, upload, auth or permission change, or when asked for a security review or pentest.
---

# Security check

Security is part of the design, not a later patch. Flag any issue you notice in passing, even outside the task, in one line.

## New feature: two-minute threat model

1. **Where does outside data come in?** Forms, URLs, uploads, webhooks, imported files, third-party APIs, LLM output.
2. **What is worth stealing or breaking?** Personal data, money movement, admin actions, credentials.
3. **How would I misuse this?** Another company's ID in the URL, a double click, a huge file, a replayed webhook. Write the top abuse case as the first test.

## Every change

| Area | Check |
| --- | --- |
| Authorization | Every view and API checks who may act; querysets are filtered to the user's scope (company, owner). Object IDs from the URL are never trusted alone. |
| Input | Validate and bound every input: forms/serializers, file type by content (not extension), size limits, allowed values. |
| Output | Escape by default; `mark_safe`, the `safe` filter, raw HTML need a reason. No inline JS under CSP. Users see generic errors; stack traces go to logs only. |
| Injection | ORM or parameterised queries only; no string-built SQL, shell or file paths from user input. |
| Secrets & PII | Never in code, logs, URLs, templates, error pages, issues or git. Logs mask IDs, emails, account numbers. |
| Sessions & CSRF | No `csrf_exempt` without a reason written down; cookies `Secure`, `HttpOnly`, `SameSite`. |
| External calls | Timeout on every call; retries are idempotent; webhooks verify signatures. |
| Files | Uploaded and generated files that hold personal data are served behind login, not from a public media path. |
| Rate limits | Sign-in, password reset, OTP and public forms are throttled. |
| CORS & caching | CORS from an explicit origin list, never `*` with credentials. Cache keys include the user and permissions. |
| Personal data | Collect only what has a purpose; know which fields are personal, and how they get deleted. |
| Dependencies | New package: maintained, widely used, pinned; read it first (`exarth-engineering:untrusted-code`). Run `pip-audit` / `npm audit` before a release; never `audit fix --force` blindly. |

**Ask first:** new or changed sign-in/auth flows, a new kind of personal data, a new external integration, CORS changes, new upload handlers, rate-limit changes, new roles or elevated permissions. These need a design note and a yes (`exarth-architecture:design-first`).

## Security review or pentest

1. Static: `bandit`, `pip-audit` (or `npm audit`), `manage.py check --deploy`, and a grep for `csrf_exempt`, raw SQL, `mark_safe`, hard-coded keys, `DEBUG` defaults, unpinned deps.
2. Live, only against a server the owner points you to: headers and CSP, auth (CSRF, cookies, brute-force lockout, reset rate-limit), CORS, XSS, admin exposure.
3. If the repo has a pentest harness (e.g. `docs/scripts/security/pentest.sh`), use it, and adjust its expectations to this project's deliberate settings so they don't show as false failures.
4. Report findings in `docs/maintenance/security/`: severity, where, how to reproduce, the fix. No secrets in the report.

Fixing a finding is a separate, agreed task.
