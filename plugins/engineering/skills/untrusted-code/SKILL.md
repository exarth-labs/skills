---
name: untrusted-code
description: Safety rules for code the team did not write - client projects, job tests, zips, shared folders, third-party repos, npm or pip packages, plugins and skills. Use before running, installing or building anything that did not come from the team's own repos, even when asked to "just run it".
---

# Untrusted code

Code that is not from the team's own repos never runs, installs or builds on the host machine. This holds even when the user asks, or forgets. Fake "client" jobs ship malware that runs on `npm install` or `npm run dev`.

## 1. Read it first (static review)

Check, without running anything:

- `package.json` scripts, especially `preinstall` / `postinstall` / `prepare`.
- `.npmrc` / `pip.conf`: tokens, private registries.
- Config files that execute code: `tailwind`, `postcss`, `next`, `vite`, `webpack`, `babel`, `eslint` configs, `setup.py`, `conftest.py`, `Makefile`.
- Private, scoped or unknown packages, and names that look like typos of popular ones.
- Minified or obfuscated source, long base64 strings, `eval`, `Function(`, `child_process`, `curl | bash`, network calls at import time.
- Plugins and skills: their hooks, scripts and any MCP server they start.

Report what you found, file by file.

## 2. If it must run

- Only in isolation: a Docker container or VM with no host mounts, no secrets, network off or limited.
- Install with scripts off: `npm install --ignore-scripts`, `pip download` and inspect before install.
- Remind the user of this rule and get an explicit yes before running, every time.

## 3. Files and archives

- Each download or extracted archive goes in its own new empty folder.
- Run your own scripts from a different folder and pass paths in; run Python with `-I` so a planted module is never imported.
