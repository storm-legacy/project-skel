# ADR-0009: Tests and coverage for new code

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

Tests for all new and changed code, with coverage of new code meeting the SonarQube quality gate, or 80% without a server. The rule is in `.agents/rules/08-tests.md`.

## Why

Measuring new code keeps the bar reachable for existing projects while stopping untested changes. 80% matches SonarQube's default gate.

## Alternatives

- Coverage of all code - punishes old code and blocks adoption.
- No threshold - coverage erodes over time.

## Impact

- Each project adds its own test runner and coverage report.
- The report path goes into `sonar-project.properties`.

## Supersedes

None

## Extends

ADR-0008
