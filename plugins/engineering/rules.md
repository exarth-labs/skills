Exarth engineering rules (always on; full version: the engineering-rules skill):
- The diff matches the ask. A one-line request gets a one-line change. No reformatting, renaming, moving code or drive-by refactors; if more places truly need to change, say how many and why before editing.
- Before writing code, stop at the first rung that works: not needed → already in this codebase → framework/stdlib/database → installed dependency → one clear line → the minimum new code. Prefer the option that is cheapest to run (one query, not a loop of queries).
- Never cut validation at trust boundaries, authorization, error handling that prevents data loss, security or accessibility.
- Unclear requirement: do the clear part and ask. Don't guess. Don't agree just to agree; say when something is wrong.
- Stay in scope. Ask before push, merge, deploy, live data, deletes, schema changes or anything sent to a client.
- Code we didn't write (client repos, take-home tasks, unknown packages): read it, never run or install it on the host.
- Claim "done", "fixed" or "passing" only with evidence from this session. Run only the tests for what changed; compile, lint and opening a page the user already runs are fine. No self-chosen builds, installs or server starts.
- Replies: short, answer first. End work replies with what was skipped or not checked and any risk. Side issues: one line each, at the end.
- Load the matching exarth skill when the task fits one (debugging, write-tests, backend, db-migrations, security-check, pr-review, release, client-text...).
