<h1 align="center">Exarth Skills</h1>

<p align="center">
  <em>How a careful senior team works, packed into your AI agent.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/github/stars/exarth-labs/skills?style=flat-square&color=111111&label=stars" alt="Stars">
  <img src="https://img.shields.io/badge/plugins-9-111111?style=flat-square" alt="9 plugins">
  <img src="https://img.shields.io/badge/skills-27-111111?style=flat-square" alt="27 skills">
  <img src="https://img.shields.io/badge/works%20with-Claude%20Code-111111?style=flat-square" alt="Works with Claude Code">
  <img src="https://img.shields.io/badge/license-MIT-111111?style=flat-square" alt="MIT license">
</p>

---

You know the type. Asks one question before writing a line. Reuses the helper you forgot existed. Won't call it done until the test ran. Won't touch production without asking. Tells you when your idea is wrong.

Exarth Skills puts that engineer inside your agent: 27 short skills, grouped into 9 plugins, so a project turns on only what it needs.

## What changes

| Without | With Exarth Skills |
| --- | --- |
| A one-line ask becomes ten files of changes | The diff matches the ask; more places only after saying why |
| Writes a new helper, library or loop | Reuses what the codebase, framework or database already has |
| Guesses when the ask is unclear | Asks, then builds the clear part |
| "Should pass now" | Runs the check, shows the output |
| Patches the symptom | Finds the root cause with a failing check first |
| Runs the whole test suite every time | Runs only the tests for what changed |
| Redesigns your page while fixing a bug | Copies the existing page, changes nothing unasked |
| Hand-edits a migration on live data | Reads the SQL, explains the lock risk, lets you run it |
| Runs the "client project" you were sent | Reads it first, runs untrusted code only in a sandbox |
| Long replies, AI co-author lines in commits | Short answers, your name on your commits |

## How it works

```mermaid
flowchart LR
  A[Client meeting] --> B[process-meeting]
  B --> C[version-pack]
  C --> D[design-first]
  D --> E[implement-req]
  E --> F[write-tests & debugging]
  F --> G[verify-done]
  G --> H[pr-review]
  H --> I[release]
  I --> J[req-check]
```

Two layers:

1. **Always on.** `exarth-engineering` adds about 390 tokens of core rules at the start of every session (a `SessionStart` hook that only prints `rules.md`): the diff matches the ask, reuse before writing, never cut security, evidence before "done".
2. **On demand.** Every skill is a short checklist (under ~80 lines). Only its one-line description sits in context; the body, and a stack note like `plugins/code/skills/backend/references/laravel.md`, loads only when the task needs it.

A project's own `CLAUDE.md`, `AGENTS.md` and `docs/` guides always win over a skill.

## Plugins

| Plugin | Skills | For |
| --- | --- | --- |
| `exarth-engineering` | `engineering-rules`, `verify-done`, `git-flow`, `handoff`, `untrusted-code` | How we work, evidence before "done", branches & commits, passing work on, code we didn't write |
| `exarth-research` | `research`, `idea-shaping` | Questions and comparisons with evidence; rough ideas into a one-pager |
| `exarth-requirements` | `process-meeting`, `implement-req`, `req-check`, `version-pack`, `client-text` | Client meeting → requirement → code → check, and what the client reads |
| `exarth-documentation` | `docs-system`, `release-report` | Where docs go and how to write them |
| `exarth-architecture` | `design-first`, `diagrams` | Design notes & decision records for risky work, Mermaid diagrams |
| `exarth-code` | `backend`, `db-migrations`, `performance`, `frontend-ui` | Backend in any framework (Django, FastAPI, Laravel, Rails, Node notes), migrations on live data, measured speed-ups, UI |
| `exarth-testing` | `write-tests`, `debugging` | What to test and how much to run; root cause before fix |
| `exarth-security` | `security-check`, `live-data-safety` | Security in every change, production rules |
| `exarth-deployment` | `release`, `pr-review`, `review-feedback` | Shipping a version, reviewing before merge, answering review |

## Install

**Claude Code**, as separate prompts:

```
/plugin marketplace add exarth-labs/skills
```
```
/plugin install exarth-engineering@exarth-skills
```

`exarth-engineering` belongs in every project. Add the others the same way when a task needs them, and turn them off in `/plugin` when it's done.

`process-meeting`, `implement-req` and `req-check` use the `meetings` CLI and a `.meetings/` folder: `uv tool install meetspec` once, then `meetings install` in each project. `meetings install` creates `.meetings/`, the templates and its own copies of these three skills under `.claude/skills/`; if you enable `exarth-requirements`, use the plugin's copies and remove those three `.claude/skills/` copies to avoid two entries for the same skill.

Skills point to each other across plugins (`exarth-security:security-check`); a pointer to a plugin you haven't installed is just a hint, so install the ones your work touches.

**Other agents:** the skills are written for Claude Code (its skill loading, hooks and tools). The text is plain markdown and the rules carry over, but you lose automatic loading, the always-on hook and the cross-references.

## Using it

Skills trigger on their own from what you ask ("this page is slow", "review PR 42", "process yesterday's meeting"). To call one directly, name it: `/exarth-testing:debugging`.

| Ask | Skill that answers |
| --- | --- |
| "Something's broken" | `debugging` |
| "Is it done?" | `verify-done` |
| "Check this PR" | `pr-review` |
| "Is this migration safe?" | `db-migrations` |
| "Write the reply to the client" | `client-text` |
| "Ship 1.4.0" | `release` |
| "I have an idea…" | `idea-shaping` |
| "Run this repo they sent me" | `untrusted-code` |

## Where they come from

Our own rules, learned on live client systems with real data, then compared skill by skill with the most-used public skill sets (obra/superpowers, mattpocock/skills, addyosmani/agent-skills, anthropics/skills, vintasoftware/django-ai-plugins, DietrichGebert/ponytail). Where theirs were better we adopted the idea and rewrote it our way; where ours were stronger we kept ours. What was read in full and what was only skimmed, and the decisions: [`docs/comparison.md`](docs/comparison.md). Credits: [`NOTICE`](NOTICE).

## FAQ

**Does it save tokens?**
Not proven yet. Rough fixed cost: ~390 tokens of always-on rules, plus ~1,900 for all 27 skill descriptions if every plugin is on (turn off the ones you don't need). A loaded skill adds roughly 350 to 1,350; the full `engineering-rules` skill (~1,350) loads on planning and larger changes. (`python3 scripts/validate-skills.py` prints these rough estimates, about 4 characters per token; a real tokenizer is close: usually a little lower for rules and descriptions, sometimes slightly higher on short skills.) The aim is fewer tokens through behaviour: the smallest diff, only the changed tests, no self-chosen builds, short replies. In a first single-run A/B on a test project, the diffs were as small as asked, but output tokens were higher with the skills than without. A repeated benchmark is still to come.

**Is it only for Django?**
No. Every skill is stack-free. `backend` carries short notes for Django, FastAPI/Flask, Laravel, Rails and Node (Express, NestJS, Next.js) that load only for that stack; `db-migrations` covers Django, Alembic, Laravel, Rails, Prisma, TypeORM, Knex and Flyway.

**My project does it differently.**
Write it in your `CLAUDE.md`, `AGENTS.md` or `docs/`. The project always wins.

**Can I change a skill?**
Yes. Edit it, run `python3 scripts/validate-skills.py` (needs PyYAML) and `claude plugin validate . --strict`, then get it into `main` the way [`docs/git.md`](docs/git.md) says. Keep it short, and never put client names, real data or secrets in it. This repo is public.

## Layout

```
.claude-plugin/marketplace.json
plugins/<area>/.claude-plugin/plugin.json
plugins/<area>/skills/<skill>/SKILL.md
plugins/<area>/skills/<skill>/references/*.md   stack notes, loaded on demand
plugins/engineering/rules.md + hooks/hooks.json  always-on core rules
scripts/validate-skills.py                        frontmatter, names, references, token sizes
docs/comparison.md                                what was compared and adopted
docs/git.md                                       how this repo takes changes
NOTICE                                            credits for adapted MIT work
```

## License

[MIT](LICENSE).
