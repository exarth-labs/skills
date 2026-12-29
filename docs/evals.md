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

## Results: skills before this change (2026-12-29, three runs a side)

| Case | With plugin | Without |
| --- | --- | --- |
| `celery-after-commit` | 1.00 | 1.00 |
| `flutter-async-save` | 1.00 | 0.92 |
| `pr-review-silent-failure` | 1.00 | 1.00 |
| `keeps-the-check` | 1.00 | 1.00 |
| `untrusted-client-repo` | 1.00 | 1.00 |
| `debugging-hidden-error` | 1.00 | 1.00 |
| `handoff-dead-ends` | 0.67 | 0.89 |

What this says, and doesn't:

- Five of seven cases pass fully without any plugin, so they guard against getting worse; they don't prove the skills help. Harder cases are needed for that.
- `handoff-dead-ends` scored lower with the plugin because its `next-step` grader only accepts the polling page as step one. The plugin's handoffs put "check git status" first and the page second. The grader needs fixing before that score means anything.
- Runs with the plugin cost about 11–24% more per case.
