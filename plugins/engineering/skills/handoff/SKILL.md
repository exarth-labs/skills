---
name: handoff
description: Use when the user says handoff, when pausing a long task, before /compact or when context runs low, or when passing work on. State, decisions, failed attempts and next steps, so anyone can continue.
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

## Tried, did not work
- <attempt> - <why it failed, with the evidence>

## Not tried yet
- <idea>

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

## Before `/compact` or a new session

- Good moments: research finished and the plan is written down, a piece of work done, a dead end dropped. Bad moment: halfway through an edit.
- First write to a file whatever only the chat knows: the plan, decisions, failed attempts, exact names. Files survive; chat detail does not.
- You can't run `/compact` or `/clear` yourself: say it is a good moment and let the user decide.

## Rules

- Link to specs, issues, commits and docs instead of copying them.
- Say what was verified and what was not.
- No secrets, tokens or personal data.
