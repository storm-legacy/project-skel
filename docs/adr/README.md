# Architecture decision records

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

Summary of every ADR, generated from the ADR files by `mise run adr-index`. Do not edit it by hand. New ADRs start from [the template](template.md).

| ADR | Name | Status | Decision |
|---|---|---|---|
| [ADR-0001](0001-agent-instructions.md) | Tool-agnostic agent instructions | Proposed | `AGENTS.md` as the entry point, with all binding rules in `.agents/RULES.md` and skills in `.agents/skills/`. |
| [ADR-0002](0002-mise.md) | mise for tools and tasks | Proposed | mise pins every tool in `mise.toml` and runs tasks from `mise.toml` and `.mise/tasks/`. |
| [ADR-0003](0003-posix-shell.md) | POSIX shell for scripts | Proposed | POSIX `sh` for every task, hook and helper script. |
| [ADR-0004](0004-conventional-commits.md) | Conventional Commits | Proposed | Conventional Commits, checked by the `commit-msg` hook. The rules are AI.04 in `.agents/RULES.md` and in `CONTRIBUTING.md`. |
| [ADR-0005](0005-documentation.md) | Documentation, glossary and ADRs in docs | Proposed | Markdown in `docs/`, grouped into one folder per kind of document, such as `docs/guides/` and `docs/adr/`. Each folder has a `README.md` index, `docs/README.md` links the indexes, and `docs/glossary.md` holds the terms. |
| [ADR-0006](0006-editorconfig.md) | EditorConfig and LF line endings | Proposed | `.editorconfig` for indentation and whitespace, `.gitattributes` for line endings, checked by editorconfig-checker. |
| [ADR-0007](0007-lint-on-commit.md) | Lint checks on every commit | Proposed | `mise run lint` runs every `lint:*` task: lychee for Markdown links, ShellCheck for scripts, editorconfig-checker for formatting, a check that the ADR summary matches the ADR files, and Trivy for secrets and vulnerable dependencies. |
| [ADR-0008](0008-sonarqube.md) | Optional SonarQube scan | Proposed | SonarQube, run with `sonar-scanner-cli` through `mise run sonar`, with results printed by `mise run sonar-issues`. |
| [ADR-0009](0009-tests-and-coverage.md) | Tests and coverage for new code | Proposed | Tests for all new and changed code, with coverage of new code meeting the SonarQube quality gate, or 80% without a server. The rules are AI.06 in `.agents/RULES.md`. |
| [ADR-0010](0010-versioning.md) | Versioning and releases from commits | Proposed | Semantic versions kept only as annotated `vX.Y.Z` git tags, computed by git-cliff from Conventional Commits and released with `mise run release`, which also writes `CHANGELOG.md`. |
| [ADR-0011](0011-dependencies.md) | Dependency selection | Proposed | A policy for choosing and pinning dependencies: the newest stable release at least 14 days old, from a maintained project, with no known vulnerabilities, pinned exactly. The rules are AI.07 in `.agents/RULES.md`. |
| [ADR-0012](0012-test-convention.md) | Test convention | Proposed | Tests run as `test:*` tasks under `mise run test`, each writing a native coverage report to `coverage/`. Requirements get [test codes](../glossary.md) `T.<CATEGORY>.<NN>`, registered in `docs/tests/README.md`, carried in test names and checked by `lint:test-codes`. |
