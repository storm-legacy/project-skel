# Contributing

## Setup

```sh
mise run init         # enable git hooks
mise run init-claude  # optional: link Claude Code to the agent files
```

## Checks

```sh
mise run lint        # every lint:* task on the working tree
mise run pre-commit  # lint, then the staged docs; run by the pre-commit hook
```

`lint:docs` checks Markdown, links and project rules with `scripts/maintain.sh`. Add a `lint:<name>` task to `mise.toml` for each language or tool, and both commands pick it up.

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

## Architecture decision records

ADRs in `docs/adr/` start as `Proposed`. After reviewing one, accept it:

```sh
mise run adr-accept 1
```

This sets the status to `Accepted`, updates the date, removes the review note and marks every ADR listed under **Supersedes** as superseded, in the ADR files and in `docs/README.md`.

## Ownership

The author of a commit takes full ownership of its content, regardless of the tools used to produce it. AI attribution is forbidden in commits, pull requests, code and docs:

- no `Co-authored-by` trailers naming an AI model or tool
- no `Assisted-by` or `Generated-by` trailers
- no "Generated with ..." footers or comments

Human co-authors are welcome.
