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
| LLM & tool output | Treat as untrusted input: never auto-run commands, code or links from model output; validate before use. |
| Output | Escape by default; raw-HTML escapes (`mark_safe`, `{!! !!}`, `html_safe`, `dangerouslySetInnerHTML`, `v-html`) need a reason. No inline JS under CSP. Users see generic errors; stack traces go to logs only. |
| Injection | ORM or parameterised queries only; no string-built SQL, shell or file paths from user input. |
| Secrets & PII | Never in code, logs, URLs, templates, error pages, issues or git. Logs mask IDs, emails, account numbers. |
| Sessions & CSRF | No `csrf_exempt` without a reason written down; cookies `Secure`, `HttpOnly`, `SameSite`. |
| External calls | Timeout on every call; retries are idempotent; webhooks verify signatures. |
| Files | Uploaded and generated files that hold personal data are served behind login, not from a public media path. |
| Rate limits | Sign-in, password reset, OTP and public forms are throttled. |
| CORS & caching | CORS from an explicit origin list, never `*` with credentials. Cache keys include the user and permissions. |
| Personal data | Collect only what has a purpose; know which fields are personal, and how they get deleted. |
| Dependencies | New package: maintained, widely used, pinned; read it first (`exarth-engineering:untrusted-code`). Run the stack's audit (`pip-audit`, `npm audit`, `composer audit`, `bundle audit`) before a release; never `audit fix --force` blindly. If a scanner is not installed, record it as not run and ask before installing. |

**Ask first:** new or changed sign-in/auth flows, a new kind of personal data, a new external integration, CORS changes, new upload handlers, rate-limit changes, new roles or elevated permissions. These need a design note and a yes (`exarth-architecture:design-first`).

## Security review or pentest

1. Static: the stack's scanners (Python `bandit` + `pip-audit` + Django `check --deploy`; PHP `composer audit`; Rails `brakeman` + `bundle audit`; JS `npm audit` + eslint security rules), then grep for CSRF exemptions, raw SQL, raw-HTML escapes, hard-coded keys, debug-mode defaults, unpinned deps. If a scanner is not installed, record it as not run and ask before installing.
2. Live, only against a server the owner points you to and in the scope they give: headers and CSP, auth (CSRF, cookies, brute-force lockout, reset rate-limit), CORS, XSS, admin exposure. Use the owner's test accounts; no destructive or denial-of-service tests; never lock out real users (stop if they are affected); no data changes or exports.
3. If the repo has a pentest harness (e.g. `docs/scripts/security/pentest.sh`), use it. Mark a check as expected only when the owner chose that setting on purpose and it is written down; never relax a check to make a real gap pass.
4. Report findings in `docs/maintenance/security/`: severity, where, how to reproduce, the fix. No secrets in the report.

Fixing a finding is a separate, agreed task.
