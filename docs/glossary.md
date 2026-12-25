# Glossary

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

- **ADR** - architecture decision record. A short file in `docs/adr/` that records one major decision, why it was made and what it changes.
- **Dependency scan** - a check of the project's dependencies, read from lockfiles and manifests, against databases of known vulnerabilities. Run by `mise run lint:deps`.
- **Secret scan** - a check of the files git would commit for credentials, keys and tokens. Run by `mise run lint:secrets`.
