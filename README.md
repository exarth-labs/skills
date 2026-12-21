# Exarth skills

Claude Code skills that hold how the Exarth team works. One plugin per area, so each project turns on only what it needs.

## Install

```
/plugin marketplace add exarth-labs/skills
/plugin install exarth-engineering@exarth-skills
```

Install the other plugins the same way. `exarth-engineering` belongs in every project; add the rest per task and turn them off when done (`/plugin`).

## Plugins

| Plugin | Skills | For |
| --- | --- | --- |
| `exarth-engineering` | `engineering-rules`, `git-flow`, `untrusted-code` | How we work, branches & commits, code we didn't write |
| `exarth-research` | `research` | Questions, comparisons, ideas, with evidence |
| `exarth-requirements` | `process-meeting`, `implement-req`, `req-check`, `version-pack`, `client-text` | Client meeting → requirement → code → check, and what the client reads |
| `exarth-documentation` | `docs-system`, `release-report` | Where docs go and how to write them |
| `exarth-architecture` | `design-first`, `diagrams` | Design notes for risky work, Mermaid diagrams |
| `exarth-code` | `django-backend`, `frontend-ui` | Backend & UI rules |
| `exarth-testing` | `write-tests` | What to test and how much to run |
| `exarth-security` | `security-check`, `live-data-safety` | Security in every change, production rules |
| `exarth-deployment` | `release`, `pr-review` | Shipping a version, reviewing before merge |

`process-meeting`, `implement-req` and `req-check` use the `.meetings/` folder and the `meetings` CLI (`uv tool install meetspec`).

## Rules for these skills

- A project's own `CLAUDE.md`, `AGENTS.md` and `docs/` guides win over a skill.
- Short: a skill is a checklist, not an essay. Under ~80 lines.
- No client names, real data, secrets or project paths. This repo is public.
- Change a skill through a PR into `development` (see `git-flow`).

## Layout

```
.claude-plugin/marketplace.json
plugins/<area>/.claude-plugin/plugin.json
plugins/<area>/skills/<skill>/SKILL.md
```
