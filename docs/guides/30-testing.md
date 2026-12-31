# Testing

The template ships no test runner. Each project adds its own, following the convention below. See [ADR-0005](../adr/0005-tests-and-coverage.md).

## Test tasks

- Add each suite as a `test:*` task in `mise.toml`, such as `test:unit` or `test:integration`. `mise run test` runs them all.
- `mise run test` fails with "no tests configured" until the first `test:*` task exists.
- Each task writes its [coverage](../glossary.md) report under the git-ignored `coverage/` folder, which `mise run test` empties first.
- Write the report in the format SonarQube reads for that language, and set its path in `sonar-project.properties`.
- Each task fails below 80% coverage, using its runner's threshold option.

## Coverage scope

- Measure all source files, including those no test loads. Many runners count only loaded files by default, which hides untested code.
- Exclude only the repository's own tooling and thin native glue that a test runner cannot execute. Any other exclusion needs the human author's approval.
- Keep the runner's exclusion list and `sonar.coverage.exclusions` the same.

## End-to-end tests

- Name the suite `test:e2e`.
- When it cannot run, such as without a device or browser, it skips with a notice.
- When `REQUIRE_E2E=1` is set, it fails on any skipped test. `mise run release` sets it, and CI should too.
- Run it yourself with `REQUIRE_E2E=1 mise run test`.

## When tests run

- The `pre-push` hook runs `mise run test`, so untested code does not leave your machine.
- `mise run sonar` runs `mise run test` first, so the uploaded coverage matches the scanned code.
- `mise run release` runs `mise run test` with `REQUIRE_E2E=1` before it writes anything.
- While no `test:*` task exists, all three skip the tests with a notice.
- `mise run lint` and the `pre-commit` hook do not run tests, so commits stay fast.

## Test codes

- A test that checks a requirement carries the requirement's [test code](../glossary.md) in its name. Small tests of helpers need no code.
- Write `T.SEC.01` in text names, as used by runners such as Vitest, Jest, Go subtests, RSpec and pytest ids.
- Write `T_SEC_01` in function names, where dots are not allowed.
- Several tests may carry the same code.
- Add a new requirement to [the registry](../tests/README.md) with the next free number in its category, status `Active` and an [acceptance scenario](../glossary.md), before writing the code.
- Mark a dropped requirement `Retired` instead of deleting it. Codes are never changed or reused.

## Choosing a runner

Pick a popular, actively maintained and stable runner and coverage tool used by large projects in the language, and pin it as any other dependency. Ask the human author when the choice is unclear.
