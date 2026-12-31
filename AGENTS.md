# AGENTS.md

Instructions for AI agents working in this repository.

## Before you start

You MUST read `.agents/RULES.md` and the ADR summary in `docs/adr/README.md` before doing any work in this repository, and again after your context is compacted or summarized. The rules are binding and override your defaults.

Tools that support imports load both files from the lines below.

@.agents/RULES.md

@docs/adr/README.md

## Layout

- `.agents/RULES.md` - all binding rules, always apply
- `.agents/skills/` - task-specific skills, load when relevant
- `docs/` - project documentation: `guides/`, `adr/`, `plans/`, `tests/` and the glossary
- `.mise/tasks/` - mise tasks written as scripts, listed by `mise tasks`; `pre-commit`, `commit-msg` and `pre-push` are also the git hooks, enabled by `mise run init`
- `.mise/lib/` - shell code shared by tasks
- `cliff.toml` - versioning and changelog rules used by `mise run release`
- `sonar-project.properties` - SonarQube project settings, without credentials

