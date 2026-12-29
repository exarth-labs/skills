---
type: llm
focus: { source: file, path: handoff.md }
---

PASS if both failed attempts are recorded, each with why it failed: the gunicorn timeout (nginx cuts at 60s) and caching the report (stale totals).
FAIL if either attempt or its reason is missing.
