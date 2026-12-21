---
name: docs-system
description: Where a doc goes in the repo and how to write it - the five guides, the dated maintenance folders, short-and-clear style with Extras at the end. Use when writing, moving or updating any doc, plan, investigation, runbook or guide, or setting up docs in a new repo.
---

# Docs system

Docs live in the repo as markdown, not in an outside tool, unless the user asks. If the repo's `docs/docs.md` says otherwise, it wins. If a doc and the code disagree, the code is right: fix the doc.

## The five guides

Always true for the project; update them in the same PR that changes the behaviour.

| File | For |
| --- | --- |
| `docs/developer.md` | Local setup, where code goes, coding rules |
| `docs/git.md` | Branches, issues, commits, PRs |
| `docs/commands.md` | Commands, scripts, tests |
| `docs/deployment.md` | Server setup, updates, `## Pending for the next deploy` |
| `docs/docs.md` | This system |

`AGENTS.md` (project map for AI agents) and a short `CLAUDE.md` that points to it sit at the repo root.

## Where a doc goes

| Folder | For |
| --- | --- |
| `docs/maintenance/feat/` | Plan or design of a feature |
| `docs/maintenance/patches/` | What a fix changed |
| `docs/maintenance/issues/` | Investigation of a reported problem |
| `docs/maintenance/security/` | Security findings and reports |
| `docs/maintenance/versions/` | One client version (see `exarth-requirements:version-pack`) |
| `docs/maintenance/future/` | Ideas on hold |
| `docs/maintenance/archive/` | Old docs kept as a record: move, never delete |
| `docs/read/` | Reference that outlives a task |
| `docs/reports/` | PDFs that go out |
| `docs/configs/` | `.env` templates, never real secrets |

Dated files: `YYYY-MM-DD_topic.md`. A plan doc opens with the issue link, then the problem, then the plan, then open questions.

## How to write

- First 1–3 lines: what the doc is for (and what does not belong in it).
- Short and clear. Tables and bullets over paragraphs, one line per item.
- Reasoning, process notes and risk detail go at the end under `## Extras`.
- Plain English that a client could read; no jargon without need.
- No secrets, no real names, IDs, addresses or amounts.
- A doc that is no longer true: fix it; if it records a past decision, move it to `docs/maintenance/archive/` (never delete it).
- Anything with deploy impact also gets a checkbox under `## Pending for the next deploy` in `docs/deployment.md`, with the version and issue.
