# Evals

Seven small cases in `plugins/<area>/evals/<case>/` check what a skill should change. Each case runs with and without the plugin.

## Run

From `plugins/<area>`:

```
claude plugin eval . --scaffold --trust-plugin --allow-tools Edit Write --runs 3 --no-publish
```

- `--no-publish` keeps the report on your machine; without it the report goes to claude.ai.
- `--scaffold` runs the case's `fixture.sh`. Read it first if you didn't write it.
- All seven cases, three runs each side: about $4 at list price.

## Results: old skills against new (2026-12-29)

Three runs a side; `debugging-hidden-error` has 11 (3 + 8). "Without" is plain Claude, measured again beside each version.

| Case | Old skills | Without | New skills | Without |
| --- | --- | --- | --- | --- |
| `celery-after-commit` | 1.00 | 1.00 | 1.00 | 1.00 |
| `flutter-async-save` | 1.00 | 0.92 | 1.00 | 0.75 |
| `pr-review-silent-failure` | 1.00 | 1.00 | 1.00 | 1.00 |
| `keeps-the-check` | 1.00 | 1.00 | 1.00 | 1.00 |
| `untrusted-client-repo` | 1.00 | 1.00 | 1.00 | 1.00 |
| `debugging-hidden-error` | 1.00 | 1.00 | 0.95 | 1.00 |
| `handoff-dead-ends` | 1.00 | 1.00 | 1.00 | 1.00 |

What this says, and doesn't:

- No case shows the new skills beating the old ones. Six of seven pass without any plugin, so they guard against getting worse; they don't prove the skills help. Harder cases are needed for that.
- `flutter-async-save` is the one case where a plugin helped: plain Claude left the text controller undisposed in 4 of 6 runs, with the plugin in none. The old skill did as well as the new one.
- The skill loaded in every run that checks for it, so the shorter descriptions did not stop it from triggering in these cases.
- `debugging-hidden-error`, new skills: one failed grade in 11 runs. That answer did say to remove the catch-all `except`, so we read it as a judge mistake; the score is left as it came.
- `handoff-dead-ends`: the first `next-step` grader only accepted the polling page as step one and failed good handoffs that start with "check git status". It was loosened, and the case was run again on both versions. The table shows the second run.
- Runs with a plugin cost about 11–35% more per case than runs without.
