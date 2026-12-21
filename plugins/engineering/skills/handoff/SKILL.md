---
name: handoff
description: Write a handoff so a teammate or a fresh session can continue the work - state, decisions, what is left, where everything is. Use when the user says handoff, when pausing a long task, when context is about to run out, or when passing work to someone else.
---

# Handoff

The next person (or session) should be able to continue without asking anything.

## Where

- Work that the team should keep: a markdown file in the repo docs (`exarth-documentation:docs-system`), usually next to the plan.
- Just for the next session: a file in the temp folder; give its full path.

## Content

```
# Handoff: <task> - <date time>

Everything below was true at the time written. Check branches, PRs and issues before acting.

## Goal
One or two lines, with the issue link.

## State
- Branch: <name>, last commit <sha>, pushed: yes/no, PR: <link or none>
- Done: <one line each>
- In progress: <what, and the exact file or step>

## Decisions
- <decision> - <why> (who agreed)

## Next
1. <first concrete step>
2. ...

## Open questions
- <question> - default if no answer: <...>

## Watch out
- <traps found, things not to touch, deploy steps owed>

## Read first
- <paths, links, docs, skills to load>
```

## Rules

- Link to specs, issues, commits and docs instead of copying them.
- Say what was verified and what was not.
- No secrets, tokens or personal data.
