# Git flow for this repo

This repo's exception to the `git-flow` skill: `main` is the only trunk. There is no `development` flow; the old `development` branch is unused and may be removed by the owner. Where this file is silent, the `git-flow` skill still applies.

- Work on the branch the owner names (for example `deepseek`); commit directly to `main` only when the owner says so.
- Do not push, merge, tag or delete a branch without the owner's yes.
- One finished thing per commit. Subject: `TYPE/SCOPE | what changed`, using the types in this history (`FEAT`, `FIX`, `UPDT`, `DOCS`). Issue IDs are not used here. No AI attribution.
- Any change under `plugins/<area>/` bumps that plugin's `version`; bump `metadata.version` in `.claude-plugin/marketplace.json` for a release.
- Before saying a change is done: `python3 scripts/validate-skills.py` and `claude plugin validate . --strict` pass.
- Keep client names, real data and secrets out of this public repo.
