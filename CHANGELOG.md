# Changelog

## v0.3.0 - 2026-12-31

### Features

- **agents:** prefer tools over scripts and stop loops
- **agents:** pin versions after 3 days and by end of life
- **agents:** require linters and container image scans

### Documentation

- **adr:** merge the ADRs into six and renumber them
## v0.2.0 - 2026-12-25

### Features

- **agents:** cover versioning, git actions, lint and secrets
- **agents:** add rules agents could only find in full ADRs
- **test:** add the test task convention and test codes

### Refactoring

- **agents:** write rule codes as AI.NN

### Documentation

- **adr:** list the adr summary check in the lint decision
- **agents:** load rules automatically and tidy agent docs
- **plans:** add a roadmap of future features
- **adr:** drop the review note from adr-0012 after review

### Build

- add lint-staged for checking staged files

### Other

- fill in the license year and copyright holder
## v0.1.0 - 2026-12-25

### Features

- **docs:** add docs, glossary and adr conventions
- **scripts:** add maintain script with lint and adr tasks
- **agents:** require tests and coverage for new code
- **agents:** pin dependencies by age, upkeep and license
- **agents:** ask the author to decide on agent-written ADRs
- **adr:** accept every proposed ADR with adr-accept all
- **adr:** generate an ADR summary for agents to read

### Refactoring

- **agents:** number rules and add workflow rules
- move hooks and scripts into mise file tasks
- **docs:** group docs into folders with indexes
- **agents:** merge rules into one RULES.md with codes
- **agents:** tighten the rules

### Documentation

- **readme:** add requirements
- **adr:** record the decisions behind the project and its tooling
- **readme:** describe the repo as a baseline to adapt
- **adr:** make the alternatives section optional
- **adr:** drop review notes and two alternatives after review

### Build

- check markdown links with lychee on lint
- add trivy secret and dependency scans to lint
- add shellcheck and editorconfig-checker to lint
- add optional sonarqube scan
- release versions from conventional commits

### Other

- initialize project skeleton
