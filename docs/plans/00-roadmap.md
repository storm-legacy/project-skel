# Roadmap

Possible future features. None has a date. Each needs a decision, and an [ADR](../glossary.md) once it is taken.

## To do

- **Security policy** - add `SECURITY.md` with how to report a vulnerability privately.

## Future features

- **CI workflow** - run `mise run lint` in GitHub Actions on every push and pull request, so checks no longer depend on local hooks that `--no-verify` skips. Run the tests there with `REQUIRE_E2E=1`. Later, a release workflow started by hand that runs `mise run release`, pushes the tag and creates a GitHub release.
- **Branching and pull requests** - decide whether work goes straight to `main` or through branches and merge or pull requests, with branch naming and merge style.
- **Dependency updates with Renovate** - open update pull requests for the pins in `mise.toml` and on tasks, waiting 3 days after each release as the dependency rule requires. Needs the CI workflow.

## Later

- Issue and pull request templates.
- A `CODEOWNERS` file.
- Lint for TOML and YAML files as `lint:*` tasks.
- Signed commits and tags.
