---
name: git-flow
description: Branches, issues, commit messages and pull requests the team way - Git Flow, TYPE/SCOPE commit subjects with the issue id, commit only when told, only your own paths. Use before any git commit, branch, push, issue or PR.
---

# Git flow

If the repo has its own `docs/git.md`, it wins over this skill.

## Branches

`main` = production, `development` = staging. Nothing is committed to either directly; everything arrives by PR.

| Work | From | Name | PR into |
| --- | --- | --- | --- |
| Feature | `development` | `feat/<id>-<name>` | `development` |
| Bug | `development` | `fix/<id>-<name>` | `development` |
| Docs | `development` | `docs/<name>` | `development` |
| Urgent prod bug | `main` | `hotfix/<name>` | `main`, then `development` the same day |
| Release | `development` | `release/x.y.z` (only when staging must freeze) | `main` |

Two branches that both have to land: one PR at a time into `development`, the one with large file moves first.

Repo that does not use a `development` branch (a solo or small repo, decided by its owner or stated in its `docs/git.md`): `main` is the only trunk. Work goes to `main` the way the owner says, by PR or directly; steps that mention `development` are skipped.

## Issues

- Open the issue before writing code, unless the user says otherwise.
- Title: `TYPE/SCOPE | what`. Body: what is wrong or wanted, where, what "done" looks like. At least one label.
- Task list in the body? Tick items off in the same pass as the commit.
- No real client data in issues or attachments.

## Commits

- **Commit only when the user says so**, and only when a piece of work is finished, not after every edit. When the task is done, say it is ready to commit and wait.
- Subject: `TYPE/SCOPE | what changed (#id)`. Types: `FEAT`, `FIX`, `HOTFIX`, `UPDT`, `DOCS`. Another repo's issue: `owner/repo#id`. Ask for the id if unsure; omit `(#id)` when the repo has no issue tracker or does not use issue ids.
- One finished thing per commit. If the user asks for one general commit at the end, include only the files you changed; never sweep up the user's unrelated changes.
- **Never** add `Co-Authored-By: Claude`, `Claude-Session` or any AI attribution.
- The user may have files staged. Always `git commit -m "..." -- <your paths>`. Never unstage their files; for a rebase or branch switch, use a worktree.
- Never commit `.env`, databases, migration files (when the repo ignores them), real client files or secrets. Stage by name, never `git add -A`.

## Pull requests

- Title like a commit. Body: what changed, why, how it was tested, `Closes #id`, and deploy notes (new env var, one-time command).
- No closing keywords for issues that stay open across several PRs.
- Never merge without the user's yes. A merged hotfix or release must be merged back into `development` where the repo uses it.
