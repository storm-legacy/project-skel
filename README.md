# project-skel

Skeleton repository for new projects developed with LLM agents. Agent instructions live in `AGENTS.md` and `.agents/`, shared by every tool.

This repository is a baseline, not a finished setup. It can and should be adjusted to the project it is used for.

## Adapting it to a project

- Update the year and copyright holder in `LICENSE`, or replace it.
- Add the project's language tooling to `mise.toml`: linters as `lint:*` tasks and a test runner with a coverage report as `test:*` tasks, see [the testing guide](docs/guides/30-testing.md).
- Remove what the project does not need, such as the SonarQube scan.
- Set `sonar.projectKey` in `sonar-project.properties` if the project uses SonarQube.
- Change `.agents/RULES.md` to fit the project.
- Record each changed decision as a new ADR that supersedes the old one, see [the ADR index](docs/adr/README.md).

## Requirements

- Linux. Scripts are POSIX `sh` and should also work on macOS, but only Linux is tested. Windows is not supported.
- [mise](https://mise.jdx.dev/) and git.

## Getting started

```sh
mise run init
mise run init-claude  # optional
```

See [CONTRIBUTING.md](CONTRIBUTING.md) for commit conventions.

## License

[MIT](LICENSE)
