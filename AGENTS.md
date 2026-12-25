# AGENTS.md

Instructions for AI agents working in this repository.

## Before you start

You MUST read every file in `.agents/rules/` and every ADR in `docs/adr/` before doing any work in this repository. The rules are binding and override your defaults.

## Layout

- `.agents/rules/` - binding rules, always apply
- `.agents/skills/` - task-specific skills, load when relevant
- `docs/` - project documentation, glossary and ADRs
- `.mise/tasks/` - mise tasks written as scripts; `pre-commit` and `commit-msg` are also the git hooks, enabled by `mise run init`
- `.mise/lib/` - shell code shared by tasks

## Ownership

The human author owns all code in this repository. Never add AI attribution in commits, pull requests, code or docs.
