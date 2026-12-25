# ADR-0007: Lint checks on every commit

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

`mise run lint` runs every `lint:*` task: lychee for Markdown links, ShellCheck for scripts, editorconfig-checker for formatting, and Trivy for secrets and vulnerable dependencies.

## Why

Problems are caught before they reach history, with tools that run offline and fast enough for a pre-commit hook.

## Alternatives

- Checks only in CI - feedback comes late and the repository has no CI yet.
- One all-in-one linter such as MegaLinter - heavy, needs Docker and is slow on every commit.

## Impact

- The `pre-commit` hook blocks commits when lint fails.
- Checks skip git-ignored files.
- Reviewed Trivy findings are accepted in `.trivyignore`.

## Supersedes

None

## Extends

ADR-0002
