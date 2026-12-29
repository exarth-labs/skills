---
name: debugging
description: Use when something is broken, throws, fails, shows nothing or a wrong result, or got slower, and before proposing any fix. Find the root cause with a check that reproduces it, then fix with a regression test.
---

# Debugging

**No fix without a root cause.** A fix that only hides the symptom comes back.

## 1. Build a check that fails on this bug

This is most of the work. Get one command that goes red on *this* bug, in seconds, every time:

1. A failing test at the level where the bug shows.
2. A request script against the dev server, or a CLI/console command with a fixture file.
3. A replay of the real input (the file, the payload), with personal data removed.
4. Old version vs new version on the same input (`git bisect run` if it started between two commits).

It must show the **user's exact symptom**, not a nearby failure. Can't build one? Stop, list what you tried, and ask for access, a sample or logs. Don't theorise without it.

Live system involved? Read only (`exarth-security:live-data-safety`). Redact secrets and personal data in everything you show.

## 2. Read and narrow

- Read the whole error and stack trace. Check what changed recently (`git log`, `git diff`, config, dependencies).
- Shrink the repro until every remaining part is needed.
- Nothing in the logs? Look for the place that hides the error: an empty `catch`, a broad `except`, a fallback to `[]` or a default. That is a second bug; report it with the first.
- Find similar code that works and list every difference.

## 3. Hypothesise

Write 3–5 ranked hypotheses, each with a prediction: "If X is the cause, changing Y makes it pass." Show the list to the user before testing; they often know which to drop.

## 4. Test one at a time

- One change per test. Use the debugger or targeted logs at the boundaries that separate the hypotheses.
- Tag temporary logs (`[DEBUG-a4f2]`) so one grep removes them all.
- Slow, not broken? Measure first (`exarth-code:performance`).

## 5. Fix

- Turn the repro into a test, watch it fail, fix the root cause, watch it pass.
- One fix. No "while I'm here" changes.
- **Three fixes failed?** Stop. The design is probably wrong. Discuss before a fourth.

## 6. Clean up & report

- Re-run the original check. Remove debug logs and throwaway scripts.
- Report: root cause in one line, the fix, the test that proves it, and anything not verified. Put the root cause in the commit or PR message.
