# Comparison with community skills

How our skills compare with the most-used public skill sets (checked December 2026), and what we took from them. Re-check when a skill is changed.

## Sources

| Repo | Stars (Dec 2026) | Read |
| --- | --- | --- |
| `obra/superpowers` | ~342k | systematic-debugging, test-driven-development, verification-before-completion, receiving-code-review, writing-plans |
| `mattpocock/skills` | ~354k | diagnosing-bugs, tdd, implement-spec, to-spec, research, handoff |
| `addyosmani/agent-skills` | ~126k | security-and-hardening, performance-optimization, shipping-and-launch, idea-refine, documentation-and-adrs, planning-and-task-breakdown, code-review-and-quality, frontend-ui-engineering |
| `anthropics/skills` | ~207k | skill-creator, webapp-testing |
| `vintasoftware/django-ai-plugins` | ~185 | django-expert, django-safe-migration, django-reviewer |

Stars measure popularity, not fit. Nothing was installed or run; only the text was read.

## Where we were already stronger (kept, small polish)

| Area | Ours | Why |
| --- | --- | --- |
| Client meetings → requirements | `process-meeting`, `req-check`, `implement-req` | No public skill goes from a transcript to traceable requirements with timestamps, mishearing checks, client confirmation and a code-vs-criteria check |
| Client versions | `version-pack` | Client's words kept unedited, apart from our reading |
| Client text | `client-text` | Forward-ready, paste-safe, defaults under every question |
| Live data | `live-data-safety` | Read-only rules for production and client portals; nothing comparable |
| Untrusted code | `untrusted-code` | Covers fake-job malware in config files and `.npmrc`; public skills only audit dependencies |
| Money & ledgers | `design-first` | Source-of-truth and reconcile rules go further than a generic ADR |
| UI in existing products | `frontend-ui` | "Match the existing page, don't redesign" is the rule reviewers enforce |

## Where we were weaker (adopted, rewritten our way)

| Gap | Taken from | Now in |
| --- | --- | --- |
| No debugging process | superpowers systematic-debugging, mattpocock diagnosing-bugs | `debugging` |
| "Done" without proof | superpowers verification-before-completion | `verify-done` |
| Handling review comments | superpowers receiving-code-review | `review-feedback` |
| Performance as a process | addyosmani performance-optimization | `performance` (keep-or-revert, EXPLAIN, cache keys) |
| Migration locks on live databases | vintasoftware django-safe-migration | `db-migrations` (any ORM; review only, owner runs them) |
| Smallest diff, reuse ladder | DietrichGebert/ponytail | `engineering-rules`: diff matches the ask, climb the reuse ladder, cheapest to run |
| Shaping a vague idea | addyosmani idea-refine | `idea-shaping` |
| Passing work on | mattpocock handoff | `handoff` |
| Weak tests | mattpocock tdd | `write-tests`: independent expected values, no tautologies, real-shaped mocks |
| Threat model | addyosmani security-and-hardening | `security-check`: abuse case first, ask-first list |
| Release safety | addyosmani shipping-and-launch | `release`: pre-release checks, rollback, after-deploy watch |
| Review structure | addyosmani code-review-and-quality | `pr-review`: bolted-on logic, approval standard |
| Decision records | addyosmani documentation-and-adrs | `design-first`: short decision record |
| Plans | superpowers writing-plans, addyosmani planning | `engineering-rules`: vertical slices, risky steps early |
| UI states & a11y | addyosmani frontend-ui-engineering | `frontend-ui`: loading/empty/error, keyboard, contrast |

## Deliberately not taken

- Parallel subagent build pipelines (`implement-spec`, `subagent-driven-development`): costly and against our one-step-at-a-time rule.
- CI gates, feature-flag rollouts, GitHub Actions: the team deploys by hand and does not use CI.
- Mandatory TDD for every change: we write tests with every change, test-first for bugs.
- Long references (10k+ words): our skills stay short checklists.
