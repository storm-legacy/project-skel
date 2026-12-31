# Tests

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

The registry of [test codes](../glossary.md). Each code names one requirement, and every test that checks it carries the code in its name, see [the testing guide](../guides/30-testing.md). `mise run lint` checks that every code used in a test is listed here and that every `Active` code has a test.

## Categories

| Category | Covers |
|---|---|
| ACC | Accessibility: usable with assistive technology, such as WCAG checks |
| COMP | Compatibility: supported platforms, browsers and API or data format versions |
| FUNC | Functional: the feature does what the requirement says |
| OBS | Observability: required logs, metrics and traces are emitted |
| PERF | Performance: latency, throughput and resource use under expected load |
| REL | Reliability: recovery from failures, retries, timeouts, no data lost on a crash |
| SCAL | Scalability: behaviour as data, users or nodes grow |
| SEC | Security: authentication, authorisation, input handling and secrets |

## Codes

The scenario says what the user does and what must be true afterwards, such as "earn 50 coins, close the app, reopen: still 50". Write it before the code.

| Code | Requirement | Status | Scenario |
|---|---|---|---|
