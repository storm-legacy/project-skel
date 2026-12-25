# ADR-0006: EditorConfig and LF line endings

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

`.editorconfig` for indentation and whitespace, `.gitattributes` for line endings, checked by editorconfig-checker.

## Why

Editors apply the same formatting without per-language formatters, and git stores text with LF so diffs stay clean across systems.

## Alternatives

- Per-language formatters only - none exist yet in a language-agnostic skeleton.
- No shared settings - mixed indentation and CRLF noise in diffs.

## Impact

- Two-space indentation by default, four for Python, tabs for Go and Makefiles.
- Windows scripts keep CRLF.
- Code blocks in Markdown lists must not be indented by an odd number of spaces.

## Supersedes

None

## Extends

None
