# ADR-0002: mise, dedicated tools and POSIX shell

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-31

## Technology

mise pins every tool in `mise.toml` and runs tasks from `mise.toml` and `.mise/tasks/`. Established tools do the linting, testing, scanning and similar jobs, with custom scripts only when the human author asks for them (AI.13 in `.agents/RULES.md`). Every task, hook and helper script is POSIX `sh`.

## Why

- **mise** - one tool installs pinned versions of every dependency and runs every task, on any machine, without a language-specific toolchain. File tasks are plain scripts that also serve as git hooks.
- **Dedicated tools** - AI agents tend to write scripts that imitate existing tools. Those scripts miss cases the tools handle, need their own maintenance and often hide a problem instead of fixing it.
- **POSIX shell** - `sh` is present on every Linux and macOS machine, needs no install and keeps scripts portable. Short functions with one job each keep the scripts readable.

## Alternatives

- make - no tool installation or version pinning.
- npm scripts or a Python task runner - ties a language-agnostic skeleton to one ecosystem.
- pre-commit framework - needs Python and manages its own tool versions.
- Custom scripts whenever they avoid a dependency - the project ends up maintaining partial copies of existing tools.
- Bash for scripts - not the default shell everywhere and invites non-portable features.
- Python for scripts - needs an interpreter and a version pin for small glue scripts.

## Impact

- Contributors need only mise and git.
- `mise run init` sets `core.hooksPath` to `.mise/tasks`, so `pre-commit`, `commit-msg` and `pre-push` run as git hooks.
- Tools used by a single opt-in task are pinned on that task, so `mise install` does not download them.
- Tasks in `.mise/tasks/` should mostly call tools pinned with mise.
- A new script needs a request or approval from the human author. Existing scripts stay until the human author decides to replace them.
- Shared shell code lives in `.mise/lib/` and is sourced by tasks.
- ShellCheck checks every script.
- Only Linux is tested; macOS should work; Windows is not supported.

## Supersedes

None

## Extends

None
