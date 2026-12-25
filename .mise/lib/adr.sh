#!/bin/sh

adr_dir=docs/adr
index=$adr_dir/README.md
review_note='> **Note:** This document was generated automatically. It may contain errors, discrepancies or be hard to read, and requires review by the human author.'

fail() {
  echo "adr: $1" >&2
  exit 1
}

section() {
  awk -v heading="## $2" '
    $0 == heading { found = 1; next }
    found && /^#/ { exit }
    found && NF { print; exit }
  ' "$1"
}

adr_id() {
  basename "$1" | cut -c1-4
}

adr_title() {
  sed -n '1s/^# ADR-[0-9]*: //p' "$1"
}

table_cell() {
  sed 's/|/\\|/g'
}

index_row() {
  title=$(adr_title "$1" | table_cell)
  status=$(section "$1" Status)
  decision=$(section "$1" Technology | table_cell)
  printf '| [ADR-%s](%s) | %s | %s | %s |\n' "$(adr_id "$1")" "$(basename "$1")" "$title" "$status" "$decision"
}

render_index() {
  printf '# Architecture decision records\n\n%s\n\n' "$review_note"
  cat <<'EOF'
Summary of every ADR, generated from the ADR files by `mise run adr-index`. Do not edit it by hand. New ADRs start from [the template](template.md).

| ADR | Name | Status | Decision |
|---|---|---|---|
EOF
  for file in "$adr_dir"/[0-9][0-9][0-9][0-9]-*.md; do
    [ -f "$file" ] || continue
    index_row "$file"
  done
}

write_index() {
  render_index >"$index.tmp"
  mv "$index.tmp" "$index"
}

check_index() {
  render_index | cmp -s - "$index" || fail "$index is out of date, run mise run adr-index"
}
