---
name: write-tests
description: Write and run tests the team way - tests in each app's tests/ package, covering happy path, edge cases, failure and permission, running only the tests for what changed. Use when adding tests for a change, fixing a bug, or asked to test or verify something.
---

# Tests

Every change ships with tests. The project's `docs/commands.md` says how to run them.

## Where

- Each app has a `tests/` package with `__init__.py`. Never loose `test_*.py` files in the app folder.
- One test file per feature or module: `tests/test_<feature>.py`.
- Name a test after the behaviour (and the REQ ID if there is one): `test_req_012_rejects_expired_invoice`.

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
- One slice at a time: one test, then the code to pass it, then the next. Not all tests first.
- Reads like a sentence: `test_other_company_user_gets_404`.

## Running

- Run **only** the tests for what changed: the one or two test files you wrote or touched. Never the whole suite, not even before a commit, unless the user asks.
- If the project's instructions say to run tests only when asked, write them and say "written, not run yet".
- For a bug: write the test first, watch it fail, then fix and watch it pass. Finding the cause: `debugging`.
- Report the real output: counts, and any failure with its message. Never "should pass".

## Other checks

- Django templates: compile them (`get_template`) after changes; `manage.py check` does not.
- UI changes: also look at the page in the browser (`exarth-code:frontend-ui`).
- Break your own code first: try the input most likely to break it before handing it over.
