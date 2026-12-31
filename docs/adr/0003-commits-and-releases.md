# ADR-0003: Conventional Commits, versioning and releases

## Status

Proposed

## Date

2026-12-25

## Technology

Conventional Commits, checked by the `commit-msg` hook, with the rules in AI.04 of `.agents/RULES.md` and in `CONTRIBUTING.md`. Semantic versions are kept only as annotated `vX.Y.Z` git tags, computed by git-cliff from the commits and released with `mise run release`, which also writes `CHANGELOG.md`.

## Why

- **Commits** - a fixed commit format makes history readable and lets tools derive versions and changelogs from it.
- **Releases** - they follow from commit history with no manual version edits, and the git tag stays the single source of truth for any language.

## Alternatives

- Free-form commit messages - no automation possible.
- semantic-release - needs Node, plugins and CI.
- release-please - needs GitHub Actions and release pull requests.
- cocogitto - below 1.0.0 it bumps `fix!` only as a patch.

## Impact

- Headers are at most 72 characters with a lowercase subject.
- The hook also rejects AI attribution, since the human author owns every commit.
- Versions start at `v0.1.0`. `feat` bumps the minor, `fix`, `perf` and `revert` the patch, other types nothing.
- Breaking changes bump the minor below 1.0.0 and the major from 1.0.0, as semantic versioning expects.
- `mise run release major` cuts `v1.0.0`, the first production release.
- Releases are cut from `main` and pushed with `git push --follow-tags`.
- `mise run release` runs the tests first, as ADR-0005 describes, and stops when they fail.
- Steps are described in `docs/guides/20-versioning.md`.

## Supersedes

None

## Extends

None
