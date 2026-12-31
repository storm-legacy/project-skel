# ADR-0006: Dependency selection

## Status

Proposed

## Date

2026-12-25

## Technology

A policy for choosing and pinning dependencies: the newest stable release at least 3 days old, from the release line supported the longest, in a maintained project, with no known vulnerabilities, pinned exactly. The rules are AI.07 in `.agents/RULES.md`.

## Why

Most [supply chain attacks](../glossary.md) ship as a new release, and many are caught within days, so waiting 3 days avoids those while staying close to current. Choosing the line with the latest [end of life](../glossary.md) postpones forced upgrades. Exact pins make installs reproducible, and writing or copying simple code avoids dependencies that are not worth their risk.

## Alternatives

- Always the latest release - exposed to compromised releases before anyone notices.
- A longer wait, such as 14 days - safer against slowly discovered attacks, but delays fixes.
- The minimum or recommended version - often closer to its end of life.
- Version ranges - installs change without a commit.

## Impact

- New and upgraded pins wait 3 days after release, so an attack found later than that can get through.
- Copied code keeps its original license notice and must use a license compatible with MIT.
- Trivy's dependency scan keeps checking pinned dependencies for known vulnerabilities.

## Supersedes

None

## Extends

ADR-0002
