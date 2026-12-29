---
name: verify-done
description: Use before saying work is done, fixed, passing or safe, before asking to commit or opening a PR, when a check is red, and when trusting another agent's report. Evidence before any claim.
---

# Verify before "done"

A claim needs evidence produced in this session. No evidence, no claim.

## The gate

1. **Which check proves it?** Name the command, test, page or file.
2. **Run it fresh** (the tests covering the change, not the whole suite unless asked), or open the file or page and look.
3. **Read the result**: exit code, counts, the actual output.
4. **Say exactly what it shows**: "12 passed, 0 failed", not "should pass".

If the project says to run tests only when asked, don't run them. Say "tests written, not run" instead of claiming they pass.

## Never move the goalposts

A failing check is fixed in the code. Not by loosening the lint, type or test config, adding an ignore or disable comment, skipping or deleting the test, raising a limit, or `--no-verify`. If the check itself is wrong, say why and ask first.

## What counts

| Claim | Evidence | Not enough |
| --- | --- | --- |
| Tests pass | Test output with 0 failures | An earlier run, "looks right" |
| Bug fixed | The original repro now passes | The code changed |
| Regression test works | It failed before the fix and passes after | It passes once |
| Template works | Compiled or rendered | A config or lint check |
| Page looks right | Seen in the browser next to the page it copies | Tests passed |
| Requirement met | Each acceptance criterion checked one by one | All tests green |
| Agent finished | The diff shows the change | The agent said so |
| Number in a report | The code line or data it came from | Memory |

## Red flags

"should", "probably", "seems to", "Done!" before a check ran, partial checks, trusting a report you did not verify.

## Report

What you verified and how. What you did not verify. Any failure with its output.
