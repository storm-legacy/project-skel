# ADR-0001: Tool-agnostic agent instructions

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

`AGENTS.md` as the entry point, with all binding rules in `.agents/RULES.md` and skills in `.agents/skills/`.

## Why

Every AI tool reads the same instructions, so switching or mixing tools does not fork the guidance. Rules are small files, one topic each, so agents load only plain, binding statements.

## Alternatives

- Tool-specific files such as `CLAUDE.md` or `.cursorrules` - they drift apart and duplicate content.
- Instructions in `README.md` - mixes human onboarding with agent rules.

## Impact

- Tool config is linked to the shared files, e.g. `mise run init-claude` links `.claude` and `CLAUDE.md`.
- Tool-specific folders are git-ignored.
- Agents must read every rule and every ADR before working.

## Supersedes

None

## Extends

None
