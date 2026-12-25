# SonarQube

> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.

The project is ready for a [SonarQube](../glossary.md) scan, but it is off until you configure it. `mise run sonar` runs it by hand. It is not part of `mise run lint`, so commits never need a server.

## Setup

1. On the SonarQube server, create a project and copy its project key.
2. Put the key in `sonar-project.properties`:

```properties
sonar.projectKey=my-project
```

3. On the server, create a project analysis token for that project.
4. Copy `.env.example` to `.env`, which git ignores, and fill in the server URL and token:

```sh
cp .env.example .env
```

5. Run the scan:

```sh
mise run sonar
```

6. Print the [quality gate](../glossary.md) status, [coverage](../glossary.md), every open issue and every [security hotspot](../glossary.md) of the last scan as raw JSON from the server:

```sh
mise run sonar-issues
```

The first run downloads the scanner, pinned in `.mise/tasks/sonar`. Extra arguments go to `sonar-scanner`, e.g. `mise run sonar -Dsonar.branch.name=main`.

For SonarQube Cloud, use `https://sonarcloud.io` as the URL and also set `sonar.organization` in `sonar-project.properties`.

In CI, set `SONAR_HOST_URL` and `SONAR_TOKEN` as secret variables instead of using `.env`.

## Safeguards

`mise run sonar` stops before scanning when:

- `SONAR_TOKEN` is not set
- `SONAR_HOST_URL` is not set, or uses `http` for a host other than `localhost` or `127.0.0.1`. For a trusted server without TLS, set `SONAR_ALLOW_HTTP=true` in `.env`; the token then travels unencrypted.
- `sonar-project.properties` is missing or has an empty `sonar.projectKey`
- `sonar-project.properties` contains `sonar.token`, `sonar.login` or `sonar.password`

The scan fails when the project does not pass its [quality gate](../glossary.md).

mise loads `.env` for every task and hides the values of variables whose names contain `TOKEN`, `SECRET` or `PASSWORD` in task output. The [secret scan](../glossary.md) also blocks commits that contain a token.
