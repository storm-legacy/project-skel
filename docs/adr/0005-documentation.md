# ADR-0005: Documentation, glossary and ADRs in docs

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

Markdown in `docs/`, grouped into one folder per kind of document, such as `docs/guides/` and `docs/adr/`. Each folder has a `README.md` index, `docs/README.md` links the indexes, and `docs/glossary.md` holds the terms.

## Why

Docs live next to the code and change in the same commit. A glossary keeps terms consistent, and ADRs record why the project looks the way it does.

## Alternatives

- A wiki - drifts from the code and is not reviewed with changes.
- Docs in `README.md` only - grows into one hard-to-read file.

## Impact

- A new kind of document gets its own folder and index, so no index grows past one kind.
- Topic files are named `NN-<topic>.md`, with the tens digit grouping a subject, so related files sort together.
- Every generated file carries a review note until the human author removes it.
- ADRs start as `Proposed` and are accepted with `mise run adr-accept`.
- Rules for writing docs are in `.agents/rules/05-docs.md`, `06-glossary.md` and `07-adr.md`.

## Supersedes

None

## Extends

None
