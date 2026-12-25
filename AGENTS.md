# AGENTS.md

Instructions for AI agents working in this repository.

## Before you start

You MUST read every file in `.agents/rules/` before doing any work in this repository. The rules are binding and override your defaults.

## Layout

- `.agents/rules/` - binding rules, always apply
- `.agents/skills/` - task-specific skills, load when relevant
- `docs/` - project documentation, glossary and ADRs
- `.githooks/` - git hooks, enabled by `mise run init`
- `scripts/` - helper scripts used by mise tasks

## Ownership

The human author owns all code in this repository. Never add AI attribution in commits, pull requests, code or docs.
