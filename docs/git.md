# Git flow for this repo

This repo's exception to the `git-flow` skill: `main` is the only trunk. There is no `development` flow; the old `development` branch is unused and may be removed by the owner. Where this file is silent, the `git-flow` skill still applies.

- Work on the branch the owner names; commit directly to `main` only when the owner says so.
- Do not push, merge, tag or delete a branch without the owner's yes.
- One finished thing per commit. Subject: `TYPE/SCOPE | what changed`, using the types in this history (`FEAT`, `FIX`, `UPDT`, `DOCS`). Issue IDs are not used here. No AI attribution.
- Any change under `plugins/<area>/` bumps that plugin's `version` (without it, installed copies never get the change; the validator checks this); bump `metadata.version` in `.claude-plugin/marketplace.json` for a release.
- Before saying a change is done: `python3 scripts/validate-skills.py` and `claude plugin validate . --strict` pass.
- Changed what a skill tells the agent? Run its eval cases before and after (`docs/evals.md`).
- Keep client names, real data and secrets out of this public repo.
