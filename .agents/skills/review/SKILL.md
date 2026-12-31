---
name: review
description: Critically review a finished change before handoff, by trying to break it. Use when asked to review or verify work in this repository, ideally in a fresh session that did not write the code.
---

# Review

Assume the change is broken and look for proof. Report only: do not fix, commit or push unless asked.

## Before you start

- If this session wrote the change, say so and recommend a fresh session.
- Read `.agents/RULES.md`, the scenarios in `docs/tests/README.md` and any plan the change implements.
- Take the scope from the request. By default review uncommitted changes, including untracked files, or the last commit when there are none.

## Steps

1. Read the full diff, then the production code that calls it.
2. Run `mise run lint`, and `REQUIRE_E2E=1 mise run test` when `test:*` tasks exist. Keep the output as evidence.
3. For each scenario the change touches, find the test that follows it through production code. Check that the test would fail if the behaviour broke.
4. Try to break each feature: act, leave, return, restart. Try empty, repeated, interrupted and failing input.
5. Check state and data against AI.16, and values that cross a boundary against AI.17.
6. Compare the docs with the code and list every conflict, as AI.18 requires.
7. Check every "done" claim and coverage number against AI.15.

## Report

- **Findings** - most severe first, each with `file:line`, the steps that trigger it, and the expected and actual result. Mark whether you reproduced it or only read the code.
- **Scenarios** - each one as passed, failed or not verified, with the command or test that shows it.
- **Not verified** - everything skipped, blocked or untested, and why.
