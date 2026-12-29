# Background jobs (Celery with Django)

The same rules hold for Django 6 tasks, RQ, Laravel queues, Sidekiq and BullMQ; only the names change.

| Topic | Rule |
| --- | --- |
| When | Email, PDF, imports, external APIs: anything slow or able to fail that the user need not wait for. A fast query stays in the request |
| Arguments | IDs and plain values, never model objects. Load the row inside the task; a row that is gone is logged and ends the task |
| Publish | After the commit: `task.delay_on_commit(id)` (Celery 5.4+) or `transaction.on_commit(...)`. Inside `atomic()` a plain `.delay()` can run before the row exists, or after a rollback |
| Lost publish | `on_commit` does not cover a broker that is down at that moment. Work that must not be lost needs a row saying "to do" and a sweep that picks it up |
| Runs twice | Assume it will: retries and redelivery. Claim the work with one conditional `update()` or a row lock, and pass an idempotency key to the provider if it takes one |
| Crash between send and save | "Sent, not recorded" and "recorded, not sent" cannot both be ruled out without the provider's key. Say which one the code risks |
| Retries | Only for errors that pass with time (`autoretry_for` timeouts and connection errors), with `retry_backoff`, `retry_jitter`, `max_retries`. A 4xx is not retried |
| Final failure | Raise it, so the task is marked failed and reaches the error tracker. Catching and returning records success |
| Time | A timeout on every external call, plus `soft_time_limit` and `time_limit` on the task |
| `acks_late` | Only on tasks safe to run twice. `task_reject_on_worker_lost` can loop a job that kills its worker |
| Schedule | One beat process. A slow periodic task can overlap itself: take a lock that expires |
| Data | Arguments and results sit in the broker and its logs: no secrets, no personal data. JSON only, never pickle |
| Deploy | Old messages meet new code: a new argument gets a default, a renamed task keeps its old name for one release. Restart workers and beat; put it in the deploy notes |
| Tests | Call the task function for its logic. `TestCase` never commits: wrap the call in `captureOnCommitCallbacks(execute=True)`. Eager mode does not test retries, routing or serialization |
