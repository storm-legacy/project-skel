# ADR-0008: Optional SonarQube scan

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

SonarQube, run with `sonar-scanner-cli` through `mise run sonar`, with results printed by `mise run sonar-issues`.

## Why

Projects built from the skeleton get static analysis, coverage and quality gates on a server when they need them, at the cost of only a project key, a URL and a token.

## Alternatives

- Scan inside `mise run lint` - every commit would need a server and a token.
- Scanner pinned in `[tools]` - every `mise install` would download it with its bundled Java.

## Impact

- The tasks refuse to run without a token, a project key and an https URL; http needs `SONAR_ALLOW_HTTP=true`.
- Secrets go in the git-ignored `.env`, which mise loads and redacts.
- Setup is described in `docs/guides/10-sonarqube.md`.

## Supersedes

None

## Extends

ADR-0002
