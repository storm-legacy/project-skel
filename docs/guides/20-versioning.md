# Versioning

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

Versions follow semantic versioning and live only in annotated git tags named `vX.Y.Z`. No file holds the version. `mise run release` reads the [Conventional Commits](../../CONTRIBUTING.md#commit-messages) since the last tag, picks the next version, writes `CHANGELOG.md`, commits it and tags the commit. See [ADR-0003](../adr/0003-commits-and-releases.md).

## Bump rules

The first release is `v0.1.0`.

| Commits since the last release | Below 1.0.0 | From 1.0.0 |
|---|---|---|
| any [breaking change](../glossary.md), `!` or `BREAKING CHANGE:` | minor, `v0.1.4` → `v0.2.0` | major, `v1.4.2` → `v2.0.0` |
| `feat` | minor, `v0.1.4` → `v0.2.0` | minor, `v1.4.2` → `v1.5.0` |
| `fix`, `perf`, `revert` | patch, `v0.1.4` → `v0.1.5` | patch, `v1.4.2` → `v1.4.3` |
| only `build`, `chore`, `ci`, `docs`, `refactor`, `style`, `test` | no release | no release |

The largest bump wins.

## Release

1. Check out `main` with no uncommitted changes.
2. Run the release:

```sh
mise run release
```

3. Publish the commit and the tag:

```sh
git push --follow-tags
```

To force a level, pass it: `mise run release patch`, `minor` or `major`.

## Major versions

Below 1.0.0 the major version never changes on its own. Cut the first production release with `mise run release major`, which gives `v1.0.0`. From then on, breaking changes bump the major version.

## Safeguards

`mise run release` stops when:

- the branch is not `main`
- tracked files have uncommitted changes
- no commit since the last tag calls for a release
- the level is not `auto`, `patch`, `minor` or `major`
- a test fails, or an end-to-end test is skipped, see [the testing guide](30-testing.md#end-to-end-tests). While no `test:*` task exists, it releases with a notice
