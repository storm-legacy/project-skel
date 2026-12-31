# ADR-0001: Agent instructions and documentation

## Status

Proposed

## Date

2026-12-25

## Technology

`AGENTS.md` as the entry point for every AI tool, with all binding rules in `.agents/RULES.md` and skills in `.agents/skills/`. Documentation is Markdown in `docs/`, grouped into one folder per kind of document, such as `docs/guides/` and `docs/adr/`, each with a `README.md` index. `docs/README.md` links the indexes and `docs/glossary.md` holds the terms.

## Why

- **Agent instructions** - every AI tool reads the same instructions, so switching or mixing tools does not fork the guidance. Rules are short sections, one topic each, so agents load only plain, binding statements.
- **Documentation** - docs live next to the code and change in the same commit. A glossary keeps terms consistent, and ADRs record why the project looks the way it does.

## Alternatives

- Tool-specific files such as `CLAUDE.md` or `.cursorrules` - they drift apart and duplicate content.
- Agent instructions in `README.md` - mixes human onboarding with agent rules.
- A wiki - drifts from the code and is not reviewed with changes.
- Docs in `README.md` only - grows into one hard-to-read file.

## Impact

- Tool config is linked to the shared files, e.g. `mise run init-claude` links `.claude` and `CLAUDE.md`.
- Tool-specific folders are git-ignored.
- Agents must read every rule and the ADR summary before working.
- A new kind of document gets its own folder and index, so no index grows past one kind.
- Topic files are named `NN-<topic>.md`, with the tens digit grouping a subject, so related files sort together.
- Every generated file carries a review note until the human author removes it.
- ADRs start as `Proposed` and are accepted with `mise run adr-accept`.
- Rules for writing docs are AI.08 to AI.10 in `.agents/RULES.md`.

## Supersedes

None

## Extends

None
