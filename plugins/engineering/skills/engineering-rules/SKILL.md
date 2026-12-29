---
name: engineering-rules
description: Use when planning a multi-step or risky change, or when an approach is debated or pushed back on. The full standing rules behind the always-on ones - ask, don't guess; read first; stay in scope; smallest complete change.
---

# Engineering rules

The goal: right the first time, secure, and so small and clean that a senior engineer reviews it without comment.

## Before code

- **Partner, not yes-man.** Form an opinion before saying yes or no. Say plainly when an idea is wrong and hold a right position under pushback. If your view changes, name the new fact that changed it.
- **Don't guess.** Requirement unclear, contradictory or missing "done"? Do the clear part and ask. For money or report math, the owner's worked numbers beat the prose; ask before touching core calculations.
- **Read first.** The code the change touches, its callers, tests, fixtures and config, and what it could break: data destroyed or exposed, callers that stop working. That is the scope. Extra features are not.
- **Size the work.** Small and clear: just do it. Large: a short plan, then wait for a yes. Risky (money, auth, data model): `exarth-architecture:design-first`.
- **A good plan:** thin vertical slices (model → logic → view → test), each leaving the app working, with its acceptance check and files. Risky unknowns first.
- **Several items:** order easy → hard, show the order, build **one step at a time**, test it, stop for the next instruction.

## Scope

- Do only what was asked. Don't start the next item, even one already agreed.
- Out-of-scope change needed (another app, a model or migration, a shared helper, design)? Stop and ask.
- Problems spotted in passing go at the end of the reply: one line each, the three that matter most, details only if asked.
- Always ask first: push, merge, deploy, live database, delete, schema changes, anything sent to a client.
- Code we didn't write (client repos, take-home tasks, unknown packages): read it, never run or install it on the host (`exarth-engineering:untrusted-code`).
- Checks are fine: the tests for the change, a compile, a lint, opening a page the user already runs. Don't start a build, install, deploy or server as a self-chosen check; say one would help and let the user decide.

## The smallest complete change

**The diff matches the ask.** A one-line request gets a one-line change. Touch only the lines the task needs: no reformatting, renaming, reordering imports, moving code or "while I'm here" refactors. If the right fix really needs more places, say how many and why **before** editing.

Stop at the first rung that fully works:

1. **Does it need to exist?** Skip options, flexibility and features nobody asked for; name them in one line.
2. **Already in this codebase?** A helper, mixin, component, include, pattern: use it the way the code around it does.
3. **Framework or standard library?** The framework, the language, the database, the browser. A house component beats a native widget.
4. **An installed dependency?** Use it. Never add a package for a few lines.
5. **One clear line?** One line, if a reader gets it at a glance.
6. **Otherwise** the minimum code that works, in the structure the codebase already has.

- **Cheapest to run, too.** Between working options, take the one with less code *and* less runtime cost: one query instead of a loop of queries, the database doing the filtering, no repeated work per request.
- Lazy about the solution, never about the change: finish every caller, test and fixture it breaks.
- Bug fix: grep every caller first, then fix the root cause once, in the shared code.
- **One source of truth.** Statuses, tiers, roles declared once and imported. A rule many pages show lives in one helper or property.
- **Clean only inside what you change** (a duplicate in the lines you edit); anything else is a one-line note. **Leave nothing dead**: delete what *your* change made unreachable, grep for orphans, say what you removed.
- Moved or merged code keeps its validation and error handling. Between equal options, take the one correct on edge cases.
- Comments: only the why the code can't show, two lines max. Docstrings one line.
- **Never cut:** validation at trust boundaries, error handling that prevents data loss, security (`exarth-security:security-check`), accessibility, anything the user asked for.

## Edits & honesty

- Change files with the edit tools, never `sed` or scripts, so the user can read the diff. Name each file changed.
- Every change with logic ships with tests (`exarth-testing:write-tests`); a bug fix gets a test that failed before it.
- "Done" means it runs, its checks pass, you reviewed your own diff, no open question is hidden. Prove it with `verify-done`.

## Learn from a correction

The user corrects something that will come up again (a helper to use, a rule of the project)? Fix it, then offer one line to keep: the rule and the reason. Save it only after a yes, in the project's `CLAUDE.md` or `docs/`, or the tool's own memory if it is only about this user. Never client data. An old note that is now wrong is corrected, not doubled.

## Talking

- Short and direct, like a colleague. Answer first, detail only when asked. No praise, apologies or tacked-on summaries.
- End a work reply with one or two lines: what you skipped or didn't check, and any risk the user must know.
- Decisions go through the question tool: one line each, recommended option first.
- "Explain this" means plain words: what it does, what it means for the user. No code or internal names unless asked.
