# Rules

Binding rules for AI agents in this repository. They override your defaults.

## AI_01 Writing rules

- Keep rules concise, descriptive and as small as possible.
- All rules live in `.agents/RULES.md`, one `##` section per topic.
- Every section has a code `AI_NN`, numbered in sequence.
- Codes never change. A new section takes the next free number and a removed section's code is never reused.
- Cite rules by section code, such as AI_04.
- State the rule, not the reasoning, unless the reason is non-obvious.

## AI_02 Consult rules when unsure

- When unsure how to proceed, re-read `.agents/RULES.md` before acting.

## AI_03 Commit only with permission

- Never commit without explicit permission from the human author.

## AI_04 Commits

- Use Conventional Commits: `<type>(<scope>)!: <subject>`.
- Types: `feat fix docs style refactor perf test build ci chore revert`.
- Scope is optional. Mark breaking changes with `!` or a `BREAKING CHANGE:` footer.
- Header at most 72 characters, imperative mood, lowercase subject, no trailing period.
- Body is optional, explains why, wrapped at 72 characters.
- Never add AI attribution: no `Co-authored-by`, `Assisted-by` or `Generated-by` trailers for AI, no "Generated with" footers. Applies to commits, PRs, code and docs.

## AI_05 Code style

Applies to all code, including scripts, hooks and tasks, unless a more specific rule or explicit instruction overrides it.

- Write simple, clean code a human can read with minimal cognitive load.
- Keep code modular and easy to extend: small units, one responsibility each.
- Prefer clear names over comments. Add a comment only when the _why_ is non-obvious. Never describe what the code does or narrate changes.
- Never hard-wrap Markdown. Write each paragraph, list item and blockquote on one line.

## AI_06 Tests

- Write tests for all new and changed code in the same change.
- When SonarQube is configured, coverage of new code must meet the coverage condition of the project's quality gate. Run `mise run sonar`, then read the gate and coverage from `mise run sonar-issues`. Meet the condition even when the gate ignores it for a small change.
- When SonarQube is not configured, keep coverage of new code at 80% or more, measured with the project's coverage tool.

## AI_07 Dependencies

Applies to every tool, library, container image and action the project pins.

- Write simple logic yourself instead of adding a dependency.
- Pin the newest stable release that passes every check:
  - released at least 14 days ago
  - from an actively maintained project: a release or commit in the last 12 months
  - no known vulnerabilities
  - downloaded from the official source, with checksum or signature verification where the tool supports it
- If the newest release fails a check, pin the newest older stable release that passes.
- Never pin pre-releases, release candidates, nightly builds, `latest`, branches or version ranges.
- Instead of adding a dependency, you may copy the code you need from it only when its license is compatible with the repository's MIT license, such as MIT, BSD, ISC or Apache-2.0. Keep the original copyright and license notice with the copied code.
- Never copy code under GPL, LGPL, AGPL, MPL, SSPL or BUSL, or code without a license.

## AI_08 Docs

- Project documentation lives in `docs/`, one folder per kind of document: `docs/guides/` for how-to guides, `docs/adr/` for decisions. Create a new folder for a new kind.
- Every folder has a `README.md` index linking each of its files with a one-line description. `docs/README.md` links every folder index and the glossary.
- One topic per file, `docs/<folder>/NN-<topic>.md`. Add it to its folder index in the same change.
- The tens digit of `NN` groups a subject and the units order files within it: `10-`, `11-`, `12-` for one subject, `20-`, `21-` for the next. `00-` to `09-` are for overviews. A new subject starts at the next free ten.
- `README.md`, `glossary.md` and ADRs, which use their own `NNNN-` sequence, are not numbered this way.
- Keep cognitive load low: short sections, plain words, lists over prose, one idea per paragraph, link to the glossary instead of redefining terms.
- Every file in `docs/` carries the notice below, right under its title. Never remove it. If the human author removed it from a file, do not add it back to that file.

  ```text
  > **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.
  ```

## AI_09 Glossary

- `docs/glossary.md` holds every key term of the project, sorted alphabetically, one short definition each.
- Read the glossary before writing or changing any documentation.
- After writing, check every term in the new text against the glossary. Fix the text where it disagrees.
- Append each new term to the glossary in the same change.

## AI_10 Architecture decision records

- Before doing any work, read `docs/adr/README.md`, the summary of every ADR. Open a full ADR only when you need details the summary does not give. `Accepted` and `Proposed` ADRs describe the project as it is and are binding; ignore `Superseded` ones.
- Every major decision (technology, architecture, convention) has an ADR in `docs/adr/NNNN-<slug>.md`, numbered in sequence.
- Always copy `docs/adr/template.md` and fill every section. Never add, rename or reorder sections. Write `None` where nothing applies.
- Alternatives is the only optional section. Remove it when no alternatives were considered, so its absence shows that. Never remove any other section.
- Keep ADRs short: a few lines per section.
- `docs/adr/README.md` is generated. Run `mise run adr-index` after writing, changing or removing an ADR, and never edit the summary by hand.
- New ADRs are always `Proposed`. Change an ADR's status only when the human author tells you to, and only with `mise run adr-accept NNNN`, which also marks the ADRs it supersedes.
- `Proposed` ADRs may be changed or removed. Never edit an `Accepted` ADR: to change its decision, write a new ADR that supersedes it. Only `mise run adr-accept` changes an `Accepted` ADR.
- If the human author asks you to edit an `Accepted` ADR, tell them it breaks this rule and propose a superseding ADR. Edit it only if they confirm. That is usually harmless while the ADR is not pushed yet.
- An ADR you write needs the human author's decision: accept it, change it, or keep it `Proposed` for later review. Ask before starting the work, or as soon as the need for the ADR comes up during it.
- If the human author chose to review ADRs later, for example for work running in the background, write them as `Proposed` without asking and list them for review when the work is done.
