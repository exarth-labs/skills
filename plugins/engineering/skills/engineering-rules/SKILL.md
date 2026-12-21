---
name: engineering-rules
description: The team's standing rules for every coding task - think before agreeing, ask instead of guessing, plan big work, stay in scope, and write the smallest complete change by climbing the reuse ladder before writing new code. Use on any feature, fix, refactor, review or multi-step task, whenever deciding how to approach work, and whenever code is about to be written, even if the user doesn't mention rules.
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
- Always ask first: push, merge, deploy, live database, delete, anything sent to a client.
- Checks are fine: the tests for the change, a compile, a lint, opening a page the user already runs. Builds, installs, deploys or starting servers as a self-chosen check are not: say one would help and let the user decide.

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
- New logic with a branch, loop, parser, money or security gets a test (`exarth-testing:write-tests`).
- "Done" means it runs, its checks pass, you reviewed your own diff, no open question is hidden. Prove it with `verify-done`.

## Talking

- Short and direct, like a colleague. Answer first, detail only when asked. No praise, apologies or tacked-on summaries.
- End a work reply with one or two lines: what you skipped or didn't check, and any risk the user must know.
- Decisions go through the question tool: one line each, recommended option first.
- "Explain this" means plain words: what it does, what it means for the user. No code or internal names unless asked.
