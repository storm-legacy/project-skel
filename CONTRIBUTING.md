# Contributing

## Setup

```sh
mise install          # install dependencies
mise run init         # enable git hooks
mise run init-claude  # optional: link Claude Code to the agent files
```

## Commit messages

Commits follow [Conventional Commits](https://www.conventionalcommits.org/):

```text
<type>(<scope>)!: <subject>

<body>

<footer>
```

- **Types:** `feat`, `fix`, `docs`, `style`, `refactor`, `perf`, `test`, `build`, `ci`, `chore`, `revert`
- **Scope:** optional, e.g. `feat(api): add pagination`
- **Breaking changes:** `!` after the type/scope or a `BREAKING CHANGE:` footer
- **Header:** at most 72 characters, imperative mood, lowercase subject, no trailing period
- **Body:** optional, explains _why_, wrapped at 72 characters

The `commit-msg` hook enforces these rules.

Keep commits small: one feature or fix each, with its tests and docs.

## Checks

`mise run lint` runs every check, and the `pre-commit` hook runs it before each commit:

- `lint:adr` - the ADR summary in `docs/adr/README.md` matches the ADR files
- `lint:editorconfig` - files follow `.editorconfig`
- `lint:links` - links between Markdown files
- `lint:shell` - shell scripts and mise tasks with ShellCheck
- `lint:test-codes` - test codes match the registry in `docs/tests/README.md`
- `lint:secrets` - secret scan with Trivy
- `lint:deps` - dependency scan with Trivy, fails on `HIGH` and `CRITICAL` vulnerabilities

`mise run lint-staged` runs the link, shell and EditorConfig checks on staged files only.

Accept a reviewed Trivy finding by adding its ID to `.trivyignore`.

A SonarQube scan is available but off by default. See [docs/guides/10-sonarqube.md](docs/guides/10-sonarqube.md) to set it up.

## Tests

`mise run test` runs every `test:*` task and writes coverage reports to `coverage/`. The `pre-push` hook runs it before each push, and `mise run release` before each release. The template has no tests; see [docs/guides/30-testing.md](docs/guides/30-testing.md) to add a runner and to use test codes.

## Working with agents

- Ask for one feature at a time, and agree on its scenario in [docs/tests/README.md](docs/tests/README.md) before the code is written.
- Have a fresh session check the result with the `review` skill in `.agents/skills/review/`. The session that wrote the code tends to confirm its own assumptions.

## Releases

Versions come from commit types. Run `mise run release` on `main`, then `git push --follow-tags`. See [docs/guides/20-versioning.md](docs/guides/20-versioning.md).

## Architecture decision records

ADRs in `docs/adr/` start as `Proposed`. A `Proposed` ADR may be changed or removed. An `Accepted` ADR is never edited: a change of decision goes into a new ADR that supersedes it. An agent that writes an ADR asks you whether to accept it, change it or keep it `Proposed`. You can instead let it write ADRs as the work goes and review them afterwards, for example when it works in the background.

After reviewing an ADR, accept it:

```sh
mise run adr-accept 1
mise run adr-accept all  # every Proposed ADR
```

This sets the status to `Accepted`, updates the date, removes the review note and marks every ADR listed under **Supersedes** as superseded, in the ADR files, then regenerates the summary in `docs/adr/README.md`. After writing, changing or removing an ADR, run `mise run adr-index`.

## Ownership

The author of a commit takes full ownership of its content, regardless of the tools used to produce it. AI attribution is forbidden in commits, pull requests, code and docs:

- no `Co-authored-by` trailers naming an AI model or tool
- no `Assisted-by` or `Generated-by` trailers
- no "Generated with ..." footers or comments

Human co-authors are welcome.
