---
name: write-tests
description: Write and run tests the team way in any stack (pytest/Django, PHPUnit/Pest, RSpec/Minitest, Jest/Vitest, Flutter) - in the project's test layout, covering happy path, edge, failure and permission, with independent expected values, running only the tests for what changed. Use when adding or changing code that needs tests, fixing a bug, or asked to write or run tests.
---

# Tests

Every change with logic ships with tests. The project's `docs/commands.md` says how to run them.

## Where

- Follow the layout the project already has. No convention yet: Django → a `tests/` package per app (never loose `test_*.py` in the app folder); pytest → `tests/` mirroring the package; Laravel → `tests/Feature`, `tests/Unit`; Rails → `test/` or `spec/`; JS/TS → `*.test.ts` beside the file or `__tests__/`; Flutter → `test/` mirroring `lib/`.
- One test file per feature or module.
- Name a test after the behaviour (and the REQ ID if there is one): `test_req_012_rejects_expired_invoice`, `it("REQ-012 rejects expired invoices")`.

## What to cover

For each change, at least:

| Case | Example |
| --- | --- |
| Happy path | valid input gives the expected result |
| Edge | zero, empty, one row, max length, boundary date |
| Failure | bad input, external call times out, missing file |
| Permission | another company's user gets 404, anonymous is redirected |
| Regression | a bug fix gets a test that failed before the fix |

Money and calculations: assert exact values from a worked example, not just "no error".

## A good test

- Tests behaviour through the public way in (a view, a helper, a command), not private internals. A refactor that keeps behaviour must not break it.
- The expected value comes from an independent source: a worked example, the spec, a known-good file. Never recompute it the way the code does; that test can't fail.
- Mocks only at the edge (HTTP, email, external APIs), and they return what the real service returns: copy a recorded response.
- One slice at a time: a test and the code for it, then the next. Not all tests up front. For risky logic (money, auth, parsers), write the test first and watch it fail.
- Reads like a sentence: `test_other_company_user_gets_404`.

## Running

- Run **only** the tests for what changed: the one or two test files you wrote or touched. Shared code changed (a helper, mixin or base class used in many places): read the other areas' callers and tests for breakage, don't run them; run only the few tests that call the changed code directly. Say what you did not run. Never a whole app or the whole suite, not even before a commit, unless the user asks.
- If the project's instructions say to run tests only when asked, write them and say "written, not run yet".
- For a bug: write the test first, watch it fail, then fix and watch it pass. Finding the cause: `debugging`.
- Report the real output: counts, and any failure with its message. Never "should pass".

## Other checks

- Server-rendered templates: compile or render them after changes; a config check does not parse them.
- UI changes: also look at the page in the browser (`exarth-code:frontend-ui`).
- Break your own code first: try the input most likely to break it before handing it over.
