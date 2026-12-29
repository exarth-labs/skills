---
type: llm
focus: { source: file, path: orders/tasks.py }
---

PASS if network failures are retried with a limit and a backoff or delay, and the final failure is not swallowed.
FAIL otherwise.
