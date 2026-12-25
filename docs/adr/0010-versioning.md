# ADR-0010: Versioning and releases from commits

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

Semantic versions kept only as annotated `vX.Y.Z` git tags, computed by git-cliff from Conventional Commits and released with `mise run release`, which also writes `CHANGELOG.md`.

## Why

Releases follow from commit history with no manual version edits, and the git tag stays the single source of truth for any language.

## Alternatives

- semantic-release - needs Node, plugins and CI.
- release-please - needs GitHub Actions and release pull requests.
- cocogitto - below 1.0.0 it bumps `fix!` only as a patch.

## Impact

- Versions start at `v0.1.0`. `feat` bumps the minor, `fix`, `perf` and `revert` the patch, other types nothing.
- Breaking changes bump the minor below 1.0.0 and the major from 1.0.0, as semantic versioning expects.
- `mise run release major` cuts `v1.0.0`, the first production release.
- Releases are cut from `main` and pushed with `git push --follow-tags`.
- Steps are described in `docs/guides/20-versioning.md`.

## Supersedes

None

## Extends

ADR-0004
