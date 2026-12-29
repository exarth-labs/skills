# Comparison with community skills

How our skills compare with the most-used public skill sets (checked 21 December 2026), and what we took from them. Re-check when a skill is changed. Credits: [`NOTICE`](../NOTICE).

## Sources

Only the text was read; nothing was installed or run. Stars measure popularity, not fit.

| Repo | Stars (Dec 2026) | Read in full | Skimmed (headings & key lists) |
| --- | --- | --- | --- |
| `obra/superpowers` | ~342k | systematic-debugging, verification-before-completion, receiving-code-review | writing-plans (first half) |
| `mattpocock/skills` | ~354k | diagnosing-bugs, tdd, implement-spec, research, handoff | to-spec (first half) |
| `addyosmani/agent-skills` | ~126k | | security-and-hardening, performance-optimization, shipping-and-launch, idea-refine, documentation-and-adrs, planning-and-task-breakdown, code-review-and-quality, frontend-ui-engineering |
| `anthropics/skills` | ~207k | | skill-creator |
| `vintasoftware/django-ai-plugins` | ~185 | django-expert | django-safe-migration, django-reviewer |
| `affaan-m/ECC` | ~331k | context-budget, silent-failure-hunter, django-celery | continuous-learning-v2, verification-loop, strategic-compact, delivery-gate, eval-harness, mcp-dependency-review, flutter-dart-code-review, hooks |
| `DietrichGebert/ponytail` | ~218k | skills/ponytail/SKILL.md, README | |

ECC was read later, on 29 December 2026, at commit `b5aa19e`: its guides, its main hooks, about 20 skills, and its issues. Not all 329 skills.

## Where we were already stronger (kept, small polish)

| Area | Ours | Why |
| --- | --- | --- |
| Client meetings → requirements | `process-meeting`, `req-check`, `implement-req` | None of the sources above goes from a transcript to traceable requirements with timestamps, mishearing checks, client confirmation and a code-vs-criteria check |
| Client versions | `version-pack` | Client's words kept unedited (personal data redacted), apart from our reading |
| Client text | `client-text` | Forward-ready, paste-safe, defaults under every question |
| Live data | `live-data-safety` | Read-only rules for production and client portals; nothing comparable in the sources |
| Untrusted code | `untrusted-code` | Covers fake-job malware in config files and `.npmrc`; the sources cover dependency and package-supply-chain audits |
| Money & ledgers | `design-first` | Source-of-truth and reconcile rules go further than a generic ADR |
| UI in existing products | `frontend-ui` | "Match the existing page, don't redesign" is the rule reviewers enforce |

## Where we were weaker (adopted, rewritten our way)

| Gap | Idea from | Now in |
| --- | --- | --- |
| No debugging process | superpowers systematic-debugging, mattpocock diagnosing-bugs | `debugging` |
| "Done" without proof | superpowers verification-before-completion | `verify-done` |
| Handling review comments | superpowers receiving-code-review | `review-feedback` |
| Performance as a process | addyosmani performance-optimization | `performance` (keep-or-revert, EXPLAIN, cache keys) |
| Migration locks on live databases | vintasoftware django-safe-migration | `db-migrations` (PostgreSQL/MySQL; the named tools; review only, owner runs them) |
| Smallest diff, reuse ladder | ponytail | `engineering-rules` and `rules.md`: diff matches the ask, reuse ladder, cheapest to run |
| Shaping a vague idea | addyosmani idea-refine | `idea-shaping` |
| Passing work on | mattpocock handoff | `handoff` |
| Weak tests | mattpocock tdd | `write-tests`: independent expected values, no tautologies, real-shaped mocks |
| Threat model | addyosmani security-and-hardening | `security-check`: abuse case first, ask-first list |
| Release safety | addyosmani shipping-and-launch | `release`: pre-release checks, rollback, after-deploy watch |
| Review structure | addyosmani code-review-and-quality | `pr-review`: bolted-on logic, verdict standard |
| Decision records | addyosmani documentation-and-adrs | `design-first`: short decision record |
| Plans | addyosmani planning | `engineering-rules`: vertical slices, risky steps early |
| Background jobs | ECC django-celery | `backend` → `references/celery.md` |
| Flutter | ECC flutter-dart-code-review | `frontend-ui` → `references/flutter.md` |
| Errors nobody sees | ECC silent-failure-hunter | `pr-review`, `debugging` |
| Loosening a check to pass it | ECC config-protection hook | `verify-done` and `rules.md`, as a rule and not a hook |
| Failed attempts lost between sessions | ECC session files, strategic-compact | `handoff` |
| AI settings and unpinned MCP servers in a repo | ECC security guide, mcp-dependency-review | `untrusted-code` |
| Lessons from corrections | ECC continuous-learning | `engineering-rules`: one line, saved only after a yes |
| Proof that skills help | ECC eval-harness; Claude Code's own `claude plugin eval` | `plugins/<area>/evals/` |
| UI states & a11y | addyosmani frontend-ui-engineering | `frontend-ui`: loading/empty/error, keyboard, contrast |

## Deliberately not taken

- ECC's hooks on every tool call: users report 90 to 200 ms per hook process and about 1.6 s per command in an older version, and one gate blocked even `git status` (its issues 4610, 2834, 1427).
- ECC's background observer: it logs every tool call to disk and runs a second model over it. Claude Code already has its own memory.
- Its size: 329 skills, 72 agents and 99 commands carry about 33,000 tokens of descriptions by our rough count (4 characters per token). Ours carry about 1,300.
- A fixed 80% test coverage rule, and tools started through unpinned `npx`.
- Parallel subagent build pipelines (mattpocock `implement-spec`): costly, and against our one-step-at-a-time rule.
- Feature-flag rollouts and CI gates: the team deploys by hand; skills don't add CI unless asked.
- Mandatory test-first for every change: tests ship with each change that has logic; for bugs and risky logic we write the test first.
- Long bundled references (10k+ words): our skills stay short; stack notes are a page each.
