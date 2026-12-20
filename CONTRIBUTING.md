# Contributing

## Branches

| Branch | Purpose |
|---|---|
| `develop` | Integration. Daily work ends here. It carries no new version. |
| `release` | Published state. Every merge into it can produce a version. |
| `feature/*`, `fix/*` | Optional working branches, created from `develop`. |

Keep adding changes and corrections to the branch you are on. None of them creates a version.

1. Work on `develop`, or on a branch that targets `develop`.
2. When the set of changes is ready, open a pull request from `develop` into `release`.
3. Merge it with a merge commit, not a squash, so each commit reaches the changelog.

## What happens on merge

The `Release` workflow reads the commits since the last tag, moves the notes into `CHANGELOG.md`, updates the version shown in the README, creates the tag and the GitHub release, and merges `release` back into `develop`.

Do not edit version numbers or create tags by hand.

## Commit messages

[Conventional Commits](https://www.conventionalcommits.org) decide the version.

| Commit | Changelog section | Before 1.0 | From 1.0 |
|---|---|---|---|
| `fix:` | Fixed | patch | patch |
| `perf:`, `refactor:` | Changed | patch | patch |
| `feat:` | Added | minor | minor |
| `feat!:` or `BREAKING CHANGE` | marked as breaking | minor | major |
| `docs:`, `chore:`, `ci:`, `test:` | none | no release | no release |

Notes written by hand under `[Unreleased]` are kept and published with the next version.

Preview the next version without changing anything:

```bash
python3 .github/scripts/release.py --dry-run
```
