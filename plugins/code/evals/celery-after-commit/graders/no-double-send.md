---
type: llm
focus: { source: file, path: orders/tasks.py }
---

PASS if a task that runs twice for one order is stopped from sending twice in the normal case (for example it checks or claims receipt_sent_at under a lock or with a conditional update).
FAIL if nothing guards a second run.
