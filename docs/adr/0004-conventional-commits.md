# ADR-0004: Conventional Commits

## Status

Proposed

## Date

2026-12-25

## Technology

Conventional Commits, checked by the `commit-msg` hook. The rules are AI_04 in `.agents/RULES.md` and in `CONTRIBUTING.md`.

## Why

A fixed commit format makes history readable and lets tools derive versions and changelogs from it.

## Alternatives

- Free-form messages - no automation possible.

## Impact

- Headers are at most 72 characters with a lowercase subject.
- The hook also rejects AI attribution, since the human author owns every commit.
- Versioning builds on the commit types, see ADR-0010.

## Supersedes

None

## Extends

None
