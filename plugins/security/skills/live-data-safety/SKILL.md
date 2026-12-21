---
name: live-data-safety
description: Rules for touching production - live databases, live servers, client portals and real client files. Read-only by default, proof for every claim, nothing downloaded or changed without a yes. Use when a task involves a live or production system, a client's live portal, real client data, or answering questions from live data.
---

# Live data safety

Live systems hold real people's data and real money. A mistake there cannot be undone with git.

## Default: look, don't touch

- Read only. No save, edit, submit, delete, import or "Yes" on a confirm dialog, on any live app or client portal. That includes "Save as draft" and "Start".
- Before clicking anything that could change state, ask.
- No database writes, shell or console commands that change data on live, unless the user asked for that exact action.
- Never connect a local tool to the production database unless the user asks.

## Real data

- Don't download client files. Read what you need in the browser or the read-only view.
- Real files that must be on disk go in the repo's gitignored local-data folder (e.g. `.local-data/`, listed in `.git/info/exclude`), never in git, docs, issues or chat.
- Never copy personal data (names, personal or member IDs, SSNs, addresses, amounts) into notes, reports, commit messages or prompts. Describe it instead: non-personal record reference (e.g. row/order key), masked value, only the field needed.

## Answering questions from live data

1. Discuss what you plan to check with the user first.
2. Every claim comes with proof: a non-personal record reference (e.g. row/order key) and only the field you read (masked where personal), and the code line that produced it. Never paste a full record or unmasked PII. Nothing from memory or assumption.
3. Take screenshots when needed as proof, not on every step; crop or mask personal data before saving, and keep them in the local-data folder, never in git, notes or chat.
4. Write the report only after the user agrees with the findings.

## Changes that reach live

- Migrations, data fixes and one-time commands: write them out with what they do to existing rows, and let the owner run them.
- Prefer additive and reversible changes. A data fix gets a dry-run mode, and its output is shown before `--apply`.
