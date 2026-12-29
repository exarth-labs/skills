---
name: pr-review
description: Use when asked to check, review or approve a PR, diff, branch or release. Read the logic for races, double sends, hidden errors, permissions and data safety, and verify every claim against the code.
---

# PR review

Merging cleanly and passing tests is not a review. Read the logic.

## 1. Context

- Read the PR body, the linked issue and any version notes. Know what "done" means.
- `gh pr diff <n>` and `gh pr view <n>`; read every changed file in full around the change, not only the hunks.

## 2. Look for

| Area | Questions |
| --- | --- |
| Correctness | Does it do what the issue asked, for every case in the issue? Off-by-one, timezones, rounding, empty input? |
| Concurrency | Two requests or two workers at once: double charge, double send, lost update? Is there a lock, unique key or status check inside a transaction? |
| External calls | Timeout set? Retry safe (idempotent)? What happens on a half-done call? Default settings safe on a fresh server? |
| Hidden errors | An empty `catch`, a broad `except`, or a failure turned into `[]`, `None` or a default? Follow that value to its callers: can "failed" be read as "nothing there" and then delete, overwrite or show an empty page? |
| Permissions | Can another user or company reach it? Staff-only really staff-only? |
| Data | Migrations additive? Migration files committed when they must not be? Effect on existing rows? |
| Security & PII | Secrets, PII in logs or URLs, `csrf_exempt`, `mark_safe`, inline JS. |
| Performance | N+1, unbounded queries, per-request file parsing. |
| Design & UI | Matches existing pages? Design changed without being asked? Dead code left behind? |
| Structure | Logic in its own helper, or a new `if` bolted onto an unrelated flow? The same condition repeated in several places (a missing helper)? A refactor that only moves complexity around? Duplicate of an existing helper? |
| Tests | Do they cover happy, edge, failure and permission? Would they fail if the fix were reverted? Is the expected value independent of the code? |

Verdict "ready" when the change clearly improves the code and does what the issue asks, even if it isn't perfect. Block on correctness, security, data safety and design drift, not on taste.

## 3. Verify claims

Every statement in the PR body, release notes or report (a number, a timeout, a column, "never", "safe to retry") is checked against the code line. Open the file and confirm.

## 4. Report

- Verdict in one line: ready / ready after fixes / not ready.
- Findings ranked by severity, each with `file:line`, what goes wrong, and a concrete case that triggers it.
- Separate what you verified from what you suspect.
- Post comments on GitHub only when the user asks. Never submit a GitHub approval or merge on your own; the verdict is advice to the user.
