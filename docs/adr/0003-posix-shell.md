# ADR-0003: POSIX shell for scripts

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

POSIX `sh` for every task, hook and helper script.

## Why

`sh` is present on every Linux and macOS machine, needs no install and keeps scripts portable. Short functions with one job each keep the scripts readable.

## Alternatives

- Bash - not the default shell everywhere and invites non-portable features.
- Python - needs an interpreter and a version pin for small glue scripts.

## Impact

- Only Linux is tested; macOS should work; Windows is not supported.
- Shared shell code lives in `.mise/lib/` and is sourced by tasks.
- ShellCheck checks every script.

## Supersedes

None

## Extends

None
