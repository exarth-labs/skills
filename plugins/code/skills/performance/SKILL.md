---
name: performance
description: Make a slow page, query, job or API faster with real numbers - baseline first, fix the measured bottleneck, re-measure, keep or revert. Use when something is slow, when optimising queries or pages, adding indexes or caching, or when asked for performance work.
---

# Performance

No optimisation without a measured problem. Every kept change has a before and an after number.

## Workflow

1. **Baseline.** Measure the real thing: query count, duplicates, DB time, total time, slowest query. Tools: Django Debug Toolbar, Laravel Debugbar/Telescope, Rails Bullet/rack-mini-profiler, SQLAlchemy echo or Prisma query logs, an APM, `EXPLAIN ANALYZE`, a timing script; browser DevTools/Lighthouse for the frontend. If the user is the one measuring, ask them for the numbers.
2. **Write it down first.** In the perf doc: a "Baseline" table, then an empty "After" table with `—`. No code yet.
3. **Find the actual bottleneck**, not the assumed one:

| Symptom | Usual cause | Check |
| --- | --- | --- |
| Many similar queries | N+1 | Duplicate queries → eager-load (`select_related`, `with()`, `includes`, `include`, `selectinload`) |
| One slow query | Missing or unused index | `EXPLAIN ANALYZE` (PostgreSQL) / `EXPLAIN` (MySQL) |
| Slow screen, fast API | Heavy JS, big images, re-renders | DevTools performance trace, bundle size |
| Slow list | Unbounded fetch | Paginate, stable order, `only()` for wide rows |
| Slow on every request | Re-parsing files, repeated work | Profile; compute once and store |
| Whole app slow at once | Connection pool, external call without timeout | DB sessions, timeouts |

4. **Fix one thing at a time**, so each number belongs to one change.
5. **Re-measure the same way** (same page, same data, same cold/warm cache) and fill the "After" table with real numbers only, never estimates.
6. **Keep or revert:**

| Result | Action |
| --- | --- |
| Clearly faster, tests green | Keep; put before/after in the commit message |
| Within noise | Revert |
| Slower, or a test broke | Revert |

Log reverted attempts too, with the reason.

## Rules

- Judge on the **production database engine**, even if local runs SQLite. Say when a local number does not carry over.
- Indexes: shape them to the query (equality columns first, then range/sort). Re-run `EXPLAIN`; an index that didn't change the plan is removed. Every index slows writes.
- Caching: only for expensive, read-often data. The key includes everything that changes the answer, **the viewer and their permissions included**. Never cache balances, permissions or anything that must be fresh.
- Every external call has a timeout.
- Correctness first: a speed-up that drops needed work is a bug.
- One page or endpoint per commit, with its doc update.
