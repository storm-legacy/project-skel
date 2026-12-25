# ADR-0012: Test convention

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-26

## Technology

Tests run as `test:*` tasks under `mise run test`, each writing a native coverage report to `coverage/`. Requirements get [test codes](../glossary.md) `T.<CATEGORY>.<NN>`, registered in `docs/tests/README.md`, carried in test names and checked by `lint:test-codes`.

## Why

Every project built from the template tests the same way, whatever its language, so agents, hooks and SonarQube find tests and reports in one place. Test codes trace each requirement to the tests that cover it.

## Alternatives

- One `test` task per project - a new kind of suite would mean editing it instead of adding a task.
- A separate coverage run - doubles the test time and invites stale reports.
- Runner tags or markers for codes - each runner does them differently and some cannot.
- Codes without a registry - a code would mean whatever its tests happen to check.

## Impact

- `mise run test` fails until a project adds its first `test:*` task; the `pre-push` hook and `mise run sonar` skip the tests with a notice until then.
- The `pre-push` hook runs the tests; lint and `pre-commit` do not, so commits stay fast.
- `mise run sonar` runs the tests first, so uploaded coverage matches the scanned code.
- Each `test:*` task fails below 80% coverage with its runner's threshold option.
- Steps are described in `docs/guides/30-testing.md`.

## Supersedes

None

## Extends

ADR-0009
