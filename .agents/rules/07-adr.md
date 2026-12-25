# Architecture decision records

- Every major decision (technology, architecture, convention) has an ADR in `docs/adr/NNNN-<slug>.md`, numbered in sequence.
- Always copy `docs/adr/template.md` and fill every section. Never add, remove, rename or reorder sections. Write `None` where nothing applies.
- Keep ADRs short: a few lines per section.
- List every ADR under "Architecture decision records" in `docs/README.md` as `- [ADR-NNNN: <title>](adr/NNNN-<slug>.md) - Proposed`.
- New ADRs are always `Proposed`. Never change an ADR's status. The human author accepts it with `mise run adr-accept NNNN`, which also marks the ADRs it supersedes.
