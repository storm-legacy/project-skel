# Docs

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
