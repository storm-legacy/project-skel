# ADR-0011: Dependency selection

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

## Status

Proposed

## Date

2026-12-25

## Technology

A policy for choosing and pinning dependencies: the newest stable release at least 14 days old, from a maintained project, with no known vulnerabilities, pinned exactly. The rule is in `.agents/rules/09-dependencies.md`.

## Why

Most [supply chain attacks](../glossary.md) ship as a new release and are caught within days, so waiting 14 days avoids them while staying close to current. Exact pins make installs reproducible, and writing or copying simple code avoids dependencies that are not worth their risk.

## Alternatives

- Always the latest release - exposed to compromised releases before anyone notices.
- Version ranges - installs change without a commit.
- Never copy code - forces a dependency for a few lines.

## Impact

- New and upgraded pins wait 14 days after release.
- Copied code keeps its original license notice and must use a license compatible with MIT.
- Trivy's dependency scan keeps checking pinned dependencies for known vulnerabilities.

## Supersedes

None

## Extends

ADR-0002
