---
name: release
description: Ship a version the Git Flow way - version bump, changelog, PR to main, tag, merge back to development, deploy notes. Use when preparing a release or hotfix, tagging a version, writing deploy steps, or when a change adds env vars, server steps or one-time commands.
---

# Release

Follow the project's `docs/git.md` and `docs/deployment.md` if they exist. A repo that does not use a `development` branch (its owner or `docs/git.md` says so) skips the `development` steps and releases from `main` the way the owner says.

## Steps

1. **Check it is ready**: every PR for the version is merged (into `development`, or `main` where the repo does not use `development`), each was reviewed (`pr-review`), and:
   - tests for the changed areas pass (and the tests of every affected area when shared code changed; say which suites you did not run), the framework's production check is clean (e.g. Django `check --deploy`), the dependency audit has no unhandled high findings;
   - no debug code, stray `print` / `console.log`, or tagged debug logs;
   - every new env var, migration and one-time command is in the deploy notes;
   - the rollback is written down: which commit or tag to go back to, and whether the migrations can be reversed.
2. **Release PR into `main`**: `development → main` (or `release/x.y.z → main` when staging was frozen); where the repo has no `development`, the branch the owner names → `main`, or the owner's direct merge. Reviewed (`pr-review`) and approved by the owner before merge. On a release branch: only bug fixes, the version bump and the changelog, never a new feature.
3. In that PR (or the commit the owner merges):
   - Bump the version where the project keeps it (`__version__`, `pyproject.toml`, `package.json`, `composer.json`, `pubspec.yaml`).
   - Move the `Unreleased` lines of `CHANGELOG.md` under `## [x.y.z] - YYYY-MM-DD`.
   - List the deploy steps in the PR body.
4. **After the owner merges and says to tag**: tag `main` (`git tag vX.Y.Z && git push origin vX.Y.Z`).
5. **Merge back** `main → development` the same day, with the owner's yes. This is the step people skip, and it is why fixed bugs come back. Sync PRs use a merge commit, not squash.
6. **After deploy**: open the key pages, run one main flow, and watch the error logs for the first hour. Errors clearly above normal → roll back first, debug after.
7. Fill `3release.md`, then move the version folder to `docs/maintenance/archive/`.

Hotfix: `hotfix/<name>` from `main`, patch version bump, PR into `main` (reviewed; or the owner's direct merge in a solo repo), then merge back into `development` where the repo uses it; steps 3 to 5.

Never merge, tag, push to `main` or deploy without the owner's yes.

## Deploy notes

Any change with deploy impact (env var, settings, server package, nginx/systemd, migration, one-time command, data fix):

- Say it plainly in the reply.
- Write it in the PR body.
- Add a checkbox under `## Pending for the next deploy` in `docs/deployment.md` with the version and issue. Remove it, or move it into the permanent guide, once it has run.
- Migrations and data commands: say what they do to existing rows. One-time data fixes run as dry-run first, then `--apply`.
- The team deploys by hand. Don't add CI/CD, GitHub Actions or Dependabot unless asked.
