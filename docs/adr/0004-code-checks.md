# ADR-0004: Formatting, lint and static analysis

## Status

Proposed

## Date

2026-12-25

## Technology

`mise run lint` runs every `lint:*` task on each commit: lychee for Markdown links, ShellCheck for scripts, editorconfig-checker for formatting, a check that the ADR summary matches the ADR files, and Trivy for secrets and vulnerable dependencies. `.editorconfig` sets indentation and whitespace, `.gitattributes` sets LF line endings. SonarQube is optional, run with `sonar-scanner-cli` through `mise run sonar`, with results printed by `mise run sonar-issues`. Projects add linters that fail on warnings, size and complexity limits, a copy-paste detector and checks that generated files are current. Projects that build a container image scan the final image with Trivy.

## Why

- **Formatting** - editors apply the same formatting without per-language formatters, and git stores text with LF so diffs stay clean across systems.
- **Lint** - problems are caught before they reach history, with tools that run offline and fast enough for a pre-commit hook.
- **SonarQube** - projects built from the skeleton get static analysis, coverage and quality gates on a server when they need them, at the cost of only a project key, a URL and a token.
- **Image scan** - the final image holds base image and system packages that a scan of the repository does not see.
- **Strict limits** - agents can miss written rules, but a failing check stops them.

## Alternatives

- Per-language formatters only - none exist yet in a language-agnostic skeleton.
- No shared formatting settings - mixed indentation and CRLF noise in diffs.
- Checks only in CI - feedback comes late and the repository has no CI yet.
- One all-in-one linter such as MegaLinter - heavy, needs Docker and is slow on every commit.
- SonarQube scan inside `mise run lint` - every commit would need a server and a token.
- SonarQube scanner pinned in `[tools]` - every `mise install` would download it with its bundled Java.

## Impact

- Two-space indentation by default, four for Python, tabs for Go and Makefiles.
- Windows scripts keep CRLF.
- Code blocks in Markdown lists must not be indented by an odd number of spaces.
- The `pre-commit` hook blocks commits when lint fails.
- Each technology a project adds brings its own linter as a `lint:*` task in the same change, as AI.11 in `.agents/RULES.md` requires. The skeleton's own Markdown and TOML files get no extra linters.
- Checks skip git-ignored files.
- `lint:duplicates` runs an established copy-paste detector, such as jscpd. The skeleton has no application code, so it ships none.
- Each committed generated file except `CHANGELOG.md` has a check that regenerates and compares it, as `lint:adr` does.
- Reviewed Trivy findings are accepted in `.trivyignore`.
- The image scan is a separate `scan:image` task, since it needs a built image and is too slow for every commit. The skeleton builds no image, so it ships no such task.
- The SonarQube tasks refuse to run without a token, a project key and an https URL; http needs `SONAR_ALLOW_HTTP=true`.
- Secrets go in the git-ignored `.env`, which mise loads and redacts.
- SonarQube setup is described in `docs/guides/10-sonarqube.md`.

## Supersedes

None

## Extends

ADR-0002
