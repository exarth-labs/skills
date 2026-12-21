---
name: version-pack
description: Start a new client version or update pack - collect every detail first, then create the version folder with README, 1notes, 2development and 3release before any code. Use when a client sends a new batch of changes, a new version starts, or the user says "new version", "update pack" or names a version number.
---

# Version pack

Every client version gets its own folder before any code is written. If the repo's `docs/docs.md` defines a different layout, follow it.

## 1. Collect everything first

Ask for and read every source: the issue and all its comments, linked documents, screenshots, attachments, meeting notes. Don't start on half of it. List what you have and ask for what is missing.

## 2. Create the folder, then fill it

`docs/maintenance/versions/vX.Y.Z-DD-MM-YYYY/`

| File | Holds |
| --- | --- |
| `README.md` | What the version is, and what each file below is for |
| `1notes.md` | The client's own words, **unedited**, each with a link to its source |
| `2development.md` | Our reading: scope, plan, decisions, open questions |
| `3release.md` | What shipped: changelog, the note to the client, the deploy steps |
| `files/` | Screenshots and attachments the client sent |

`1notes.md` opens with a record block, filled in as the version moves:

```
version:  1.6.4 > 1.6.5        (tagged v1.6.5 on main, 30 Sep 2026)
branches: feat/437-archive     → development
issues:   #437
PR:       #446
```

## 3. Rules

- Nothing in `1notes.md` is reworded. Anything we decide, assume or rename goes in `2development.md`. The one exception: personal data (member names, IDs, amounts, addresses) is replaced with `[redacted]`, and the source link points to the original.
- Attachments with real personal data never go in `files/` or git. They go in the repo's gitignored local-data folder, and the doc says where.
- `2development.md` lists the items easy → hard, with an open-questions section at the end. Questions for the client follow `client-text`.
- Code starts only after the owner agrees with `2development.md`.
- After the release, move the folder to `docs/maintenance/archive/`. Never delete it.
