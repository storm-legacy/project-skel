# Rules

Binding rules for AI agents in this repository. They override your defaults.

## AI.01 Writing rules

- Keep rules short. State the rule, not the reasoning, unless the reason is non-obvious.
- One `##` section per topic, coded `AI.NN` in sequence. Never change or reuse a code. Cite rules by code.

## AI.02 Consult rules when unsure

- When unsure how to proceed, re-read this file before acting.
- Re-read this file after the context is compacted or summarized, when starting a new task in a long session, and before reporting a change as finished. Then check your work against it.

## AI.03 Git only with permission

- Never commit, tag, release or push without explicit permission from the human author.

## AI.04 Commits

- Use Conventional Commits, `<type>(<scope>)!: <subject>`, with types `feat fix docs style refactor perf test build ci chore revert`. Mark breaking changes with `!` or a `BREAKING CHANGE:` footer.
- The type sets the next version: `feat` bumps the minor, `fix`, `perf` and `revert` the patch, a breaking change the major from 1.0.0 and the minor before. Pick it by the change's real effect, see `docs/guides/20-versioning.md`.
- Header at most 72 characters, imperative, lowercase subject, no trailing period. Optional body explains why, wrapped at 72.
- Never add AI attribution to commits, PRs, code or docs: no AI `Co-authored-by`, `Assisted-by` or `Generated-by` trailers, no "Generated with" footers.

## AI.05 Code style

- Applies to all code, including scripts and tasks.
- Write simple code a human can follow with little effort: small units, one responsibility each, easy to extend.
- Prefer clear names over comments. Comment only a non-obvious why, never what the code does or what you changed.
- Write scripts and tasks in POSIX `sh`, with code shared by tasks in `.mise/lib/`.
- Never hard-wrap Markdown: one line per paragraph, list item and blockquote. Indent by multiples of two spaces, so never nest a code block under a numbered list item.

## AI.06 Tests

- Write tests for new and changed code in the same change. The repository's own tooling, such as `.mise/` tasks, hooks and helpers, may be left out of tests and coverage; exclude it from SonarQube with `sonar.coverage.exclusions`.
- Add each suite as a `test:*` task, which `mise run test` runs. It writes its coverage report under `coverage/`, in the format SonarQube reads for the language with the path set in `sonar-project.properties`, and fails below 80% coverage.
- Coverage of new code must meet the SonarQube quality gate, checked with `mise run sonar`, which runs the tests first, and `mise run sonar-issues`, even when the gate skips the condition for a small change.
- An end-to-end suite that cannot run, such as without a device, skips with a notice. When `REQUIRE_E2E=1` is set, it fails on any skipped test.
- A test that checks a requirement carries the requirement's code from `docs/tests/README.md` in its name: `T.SEC.01` in text names, `T_SEC_01` in function names. Add a new requirement there with the next free number in its category; mark a dropped one `Retired` and never reuse its code.
- Before choosing a test runner or coverage tool, research the popular, actively maintained, stable options used by large projects, and ask the human author when unsure.

## AI.07 Dependencies

- Write simple logic yourself instead of adding a dependency. You may copy code from a dependency under an MIT-compatible license, such as MIT, BSD, ISC or Apache-2.0, keeping its copyright notice. Never copy GPL, LGPL, AGPL, MPL, SSPL, BUSL or unlicensed code.
- Pin every tool, library, image and action to the newest stable release that is at least 3 days old, comes from a project with a release or commit in the last 12 months, has no known vulnerabilities, and is downloaded from the official source with checksum or signature checks where supported. If it fails a check, pin the newest older release that passes. `mise ls-remote <tool>` lists versions without dates; take release dates from the project's releases, such as `https://api.github.com/repos/<owner>/<repo>/releases`.
- Do not settle for the minimum or recommended version a document names. When a project maintains several release lines, compare their end-of-life dates, such as on `https://endoflife.date`, and pin the newest passing release of the line supported the longest. Never pin a line past its end of life.
- Never pin pre-releases, nightly builds, `latest`, branches or version ranges.
- Pin tools in `[tools]` of `mise.toml`, or on the task with `#MISE tools=` when only one opt-in task uses them.

## AI.08 Docs

- Docs live in `docs/`, one folder per kind, such as `guides/`, `adr/`, `plans/` and `tests/`, each with a `README.md` index that links every file with a one-line description. `docs/README.md` links every index and the glossary.
- Write one topic per file, named `NN-<topic>.md`, and add it to its folder index. The tens digit groups a subject (`10-`, `11-`, then `20-`); `00-` to `09-` are overviews. Indexes, the glossary and ADRs keep their own names.
- Write short sections in plain words, lists over prose, and link to the glossary instead of redefining terms.
- Put this notice right under the title of every file in `docs/`. Never remove it, and do not add it back where the human author removed it.

  ```text
  > **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.
  ```

## AI.09 Glossary

- `docs/glossary.md` holds every key term, sorted alphabetically, one short definition each. Read it before writing docs, use its terms, and add new terms in the same change.

## AI.10 Architecture decision records

- Before any work, read the ADR summary in `docs/adr/README.md`. Open a full ADR only for details. `Accepted` and `Proposed` ADRs are binding; `Superseded` ones are not.
- Record every major decision (technology, architecture, convention) as `docs/adr/NNNN-<slug>.md` with the next free number, copied from `docs/adr/template.md`, a few lines per section. Keep every section, writing `None` where nothing applies, except Alternatives, which you leave out when none were considered. Then run `mise run adr-index`.
- Ask the human author to accept, change or keep `Proposed` each ADR you write, before starting the work or as soon as the need comes up. If they chose to review later, write ADRs as `Proposed` without asking and list them when done.
- `Proposed` ADRs may be changed or removed. `Accepted` ADRs are only superseded by a new ADR: if asked to edit one, warn that it breaks this rule and edit only if they confirm, which is usually fine before it is pushed. Change a status only with `mise run adr-accept`, and only when told to.

## AI.11 Checks

- Run `mise run lint` before finishing a change and fix what it reports. `mise run lint-staged` checks only staged files.
- Use the project's tasks, listed by `mise tasks`, instead of doing their job by hand. Run them with `mise run`, not directly.
- Add every new check as a `lint:*` task, so `mise run lint` and the `pre-commit` hook run it.
- When a change introduces a language, framework or config format, add its established linter, and its formatter in check mode where one is commonly used, as `lint:*` tasks in the same change. If none fits, tell the human author.
- Keep `lint:*` tasks fast enough to run on every commit, offline where possible. Put slow checks in the `pre-push` hook or a separate task.
- A project that builds a container image scans the final image, as built for release, with `trivy image` for vulnerabilities and secrets. Add it as a `scan:image` task that fails on `HIGH` and `CRITICAL` findings, in the same change as the image. Run it after every image build and never publish an image that fails it.
- Never edit generated files by hand: `mise run release` writes `CHANGELOG.md` and `mise run adr-index` writes `docs/adr/README.md`.
- Add a Trivy finding to `.trivyignore` only after the human author has reviewed it.

## AI.12 Secrets

- Never print, log or copy values from `.env` or other secret files. Refer to variables by name.

## AI.13 Tools before scripts

- Use the established tool made for the job, such as a linter, formatter, contract test framework or scanner. Never write a script that imitates one.
- Fix the cause of a problem. Never script around it.
- Add a script only when the human author asks for it. If no tool fits, say what you checked and ask first. A task that only calls a tool is fine.
- Keep throwaway scripts out of the repository.

## AI.14 Loops

- During long work, check regularly that recent steps brought new information or progress.
- Never rerun a failing command unless something relevant changed. After three failed attempts at the same problem, stop, then change the approach or report what you tried and ask if possible.
- Give every wait, poll and retry a limit.
