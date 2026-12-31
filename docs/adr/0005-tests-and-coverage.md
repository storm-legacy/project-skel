# ADR-0005: Tests, coverage and test codes

## Status

Proposed

## Date

2026-12-26

## Technology

Tests for all new and changed code, run as `test:*` tasks under `mise run test`, each writing a native coverage report to `coverage/`. Coverage of new code meets the SonarQube quality gate, or 80% without a server. Requirements get [test codes](../glossary.md) `T.<CATEGORY>.<NN>`, registered in `docs/tests/README.md`, carried in test names and checked by `lint:test-codes`. Each requirement has an acceptance scenario, written before the code. Coverage counts all source files, with a short list of exclusions. End-to-end tests may not be skipped when `REQUIRE_E2E=1` is set, as `mise run release` does. The rules are AI.06 in `.agents/RULES.md`.

## Why

- **Coverage** - measuring new code keeps the bar reachable for existing projects while stopping untested changes. 80% matches SonarQube's default gate.
- **Convention** - every project built from the template tests the same way, whatever its language, so agents, hooks and SonarQube find tests and reports in one place.
- **Test codes** - they trace each requirement to the tests that cover it.
- **Scenarios** - tests written after the code tend to confirm what it does, not what the user needs.
- **No silent skips** - a skipped end-to-end suite looks like a pass.

## Alternatives

- Coverage of all code - punishes old code and blocks adoption.
- No coverage threshold - coverage erodes over time.
- One `test` task per project - a new kind of suite would mean editing it instead of adding a task.
- A separate coverage run - doubles the test time and invites stale reports.
- Runner tags or markers for codes - each runner does them differently and some cannot.
- Codes without a registry - a code would mean whatever its tests happen to check.
- Always failing on skipped end-to-end tests - blocks every push from a machine without a device.

## Impact

- Each project adds its own test runner and coverage report, with the report path in `sonar-project.properties`.
- `mise run test` fails until a project adds its first `test:*` task; the `pre-push` hook and `mise run sonar` skip the tests with a notice until then.
- The `pre-push` hook runs the tests; lint and `pre-commit` do not, so commits stay fast.
- `mise run release` runs the tests with `REQUIRE_E2E=1` and releases with a notice while no `test:*` task exists.
- `mise run sonar` runs the tests first, so uploaded coverage matches the scanned code.
- Each `test:*` task fails below 80% coverage with its runner's threshold option.
- Steps are described in `docs/guides/30-testing.md`.

## Supersedes

None

## Extends

ADR-0004
