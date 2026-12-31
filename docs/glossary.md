# Glossary

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

- **Acceptance scenario** - a short sequence of user steps and the result that must follow, which shows that a requirement is met. Kept in `docs/tests/README.md`.
- **ADR** - architecture decision record. A short file in `docs/adr/` that records one major decision, why it was made and what it changes.
- **Breaking change** - a change that makes existing use of the project stop working. Marked with `!` after the commit type or a `BREAKING CHANGE:` footer.
- **CI** - continuous integration: checks that run on a server for every push or pull request, such as a GitHub Actions workflow.
- **Coverage** - the share of code lines that tests run, measured by the project's coverage tool from a test run.
- **Dependency scan** - a check of the project's dependencies, read from lockfiles and manifests, against databases of known vulnerabilities. Run by `mise run lint:deps`.
- **End-to-end test** - a test that drives the whole running application the way a user does. Run by `test:e2e` in projects that have one.
- **End of life (EOL)** - the date after which a release line, such as a major version, no longer gets fixes, including security fixes.
- **Image scan** - a check of a built container image, including its base image and system packages, for known vulnerabilities and secrets. Run by `mise run scan:image` in projects that build an image.
- **Long-term support (LTS)** - a release line its project commits to supporting for longer than its other lines, usually years.
- **Maintenance period** - the later part of a release line's support, after active development ends, when it gets only important bug fixes and security fixes, but no new features.
- **New code** - code added or changed since the baseline SonarQube compares against, such as the previous version. The default quality gate checks only new code.
- **Quality gate** - a set of conditions on SonarQube results, such as coverage or new issues, that a project must meet to pass.
- **Release** - a version of the project: an annotated `vX.Y.Z` tag on `main` and its section in `CHANGELOG.md`. Created by `mise run release`.
- **Secret scan** - a check of the files git would commit for credentials, keys and tokens. Run by `mise run lint:secrets`.
- **Security hotspot** - code SonarQube marks for manual security review. Unlike an issue, it is not a confirmed problem until someone reviews it.
- **Security patches period** - the time during which a release line gets security fixes. Often the last stage before end of life, when other bugs are no longer fixed.
- **Supply chain attack** - an attack that ships malicious code through a dependency, for example a compromised release of a tool or library.
- **Test code** - a code such as `T.SEC.01` that names one requirement in `docs/tests/README.md`. Tests that check the requirement carry it in their name.
