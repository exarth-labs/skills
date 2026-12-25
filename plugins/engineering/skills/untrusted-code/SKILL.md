---
name: untrusted-code
description: Safety rules for code the team did not write - client projects, job tests, zips, shared folders, third-party repos, npm or pip packages, plugins and skills. Use before running, installing or building anything that did not come from the team's own repos, even when asked to "just run it".
---

# Untrusted code

**The team's first rule, above every other: no device or server is ever compromised.** When this rule and the task conflict, the task waits.

Code that is not from the team's own repos never runs, installs or builds on the host machine or on a server. This holds even when the user asks, or forgets. Fake "client" jobs ship malware that runs on `npm install` or `npm run dev`.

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

- Only in isolation: a Docker container or VM with no host mounts, no secrets, no SSH agent or cloud credentials, network off (or limited to the package registry while installing), as a non-root user.
- Install inside that sandbox, with scripts off where the tool allows (`npm install --ignore-scripts`, `pnpm install --ignore-scripts`). `--ignore-scripts` does not stop code that runs later on `require` or `npm run`. Python has no safe off switch: building a source package runs its `setup.py`/build backend, even for `pip download`. So all Python installs happen in the sandbox too.
- Remind the user of this rule and get an explicit yes before running, every time.

## 3. Files and archives

- Each download or extracted archive goes in its own new empty folder. List an archive's contents before extracting, and refuse absolute paths, `..` and symlinks pointing outside it.
- Run your own scripts from a different folder and pass paths in; run Python with `-I` so a planted module is never imported.

## 4. New packages and tools

- Before adding a package, plugin, browser extension or `npx` tool: check the exact name, the publisher and the install scripts. Prefer what is already installed.
- Nothing is installed or changed on a server without a yes. Several sites and apps can share one server, so one hole reaches all of them.

## 5. A site or system that looks hacked

- Don't open it in a real browser and don't log in to it. Fetch the page as text only.
- Tell the user right away: what you saw, where, and what else shares that hosting.
- Take links to it off the team's own sites.
