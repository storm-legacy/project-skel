#!/bin/sh
set -eu

docs=docs
toc=docs/README.md
glossary=docs/glossary.md
adr_dir=docs/adr
template=docs/adr/template.md
note='^> \*\*Note:\*\* This document was generated automatically'
status_pattern='^(Proposed|Accepted|Superseded by ADR-[0-9]{4})$'
glossary_entry='- \*\*[^*]*\*\* - .'

fail() {
  echo "maintain: $1" >&2
  exit 1
}

edit() {
  sed "$2" "$1" >"$1.tmp"
  mv "$1.tmp" "$1"
}

markdown_files() {
  git ls-files -co --exclude-standard '*.md' | while IFS= read -r file; do
    if [ -f "$file" ]; then
      echo "$file"
    fi
  done
}

check_wrapping() {
  markdown_files | xargs awk '
    function is_blank(line) { return line ~ /^[ \t>]*$/ }
    function is_quote(line) { return line ~ /^>/ }
    function starts_block(line) { return line ~ /^[ \t]*(#|[-*+] |[0-9]+\. |\||```|<)/ }
    function ends_block(line) { return line ~ /^[ \t]*(#|\||```)/ }

    function is_wrapped(previous, line) {
      if (is_blank(line) || is_blank(previous) || ends_block(previous)) return 0
      if (is_quote(line) && is_quote(previous)) return 1
      if (is_quote(line) || is_quote(previous)) return 0
      return !starts_block(line)
    }

    FNR == 1 { previous = ""; in_fence = 0 }

    /^[ \t]*```/ { in_fence = !in_fence; previous = $0; next }

    !in_fence && is_wrapped(previous, $0) {
      print FILENAME ":" FNR ": hard-wrapped Markdown, join with the previous line"
    }

    { previous = $0 }
  ' || echo "maintain: wrap check failed to run"
}

prose() {
  awk '/^[ \t]*```/ { in_fence = !in_fence; next } !in_fence' "$1" | sed 's/`[^`]*`//g'
}

link_targets() {
  prose "$1" | grep -o '\]([^)]*)' | sed 's/^](\(.*\))$/\1/' || true
}

check_links() {
  for file in $(markdown_files); do
    for target in $(link_targets "$file"); do
      case $target in
        http://* | https://* | mailto:* | '#'*) continue ;;
      esac
      [ -e "$(dirname "$file")/${target%%#*}" ] || echo "$file: broken link: $target"
    done
  done
}

new_files() {
  {
    git diff --cached --name-only --diff-filter=A -- "$1"
    git ls-files --others --exclude-standard -- "$1"
  } | sort -u
}

section() {
  awk -v heading="## $2" '
    $0 == heading { found = 1; next }
    found && /^#/ { exit }
    found && NF { print; exit }
  ' "$1"
}

set_section() {
  awk -v heading="## $2" -v value="$3" '
    $0 == heading { found = 1; print; next }
    found && NF { print value; found = 0; next }
    { print }
  ' "$1" >"$1.tmp"
  mv "$1.tmp" "$1"
}

adr_files() {
  for file in "$adr_dir"/[0-9][0-9][0-9][0-9]-*.md; do
    if [ -f "$file" ]; then
      echo "$file"
    fi
  done
}

find_adr() {
  set -- "$adr_dir/$1"-*.md
  [ -f "$1" ] || fail "no file matches $1"
  echo "$1"
}

adr_id() {
  basename "$1" | cut -c1-4
}

adr_title() {
  sed -n '1s/^# ADR-[0-9]\{4\}: //p' "$1"
}

index_line() {
  echo "- [ADR-$(adr_id "$1"): $(adr_title "$1")](adr/$(basename "$1")) - $(section "$1" Status)"
}

check_new_docs() {
  for file in $(new_files "$docs"); do
    case $file in
      "$adr_dir"/[0-9]*) continue ;;
      *.md) ;;
      *) continue ;;
    esac
    sed -n 3p "$file" | grep -q "$note" ||
      echo "$file:3: new doc needs the generated-docs note under its title"
  done
}

check_toc() {
  for file in "$docs"/*.md; do
    link=${file#"$docs"/}
    [ "$file" = "$toc" ] && continue
    grep -Fq "]($link)" "$toc" || echo "$toc: missing link to $link"
  done
  for file in $(adr_files); do
    line=$(index_line "$file")
    grep -Fxq -- "$line" "$toc" || echo "$toc: expected line: $line"
  done
}

check_glossary() {
  grep -n '^- ' "$glossary" | grep -v "^[0-9]*:$glossary_entry" |
    sed "s|^\([0-9]*\):.*|$glossary:\1: entry must be '- **Term** - definition'|" || true

  terms=$(sed -n 's/^- \*\*\([^*]*\)\*\* - .*/\1/p' "$glossary")
  sorted=$(printf '%s\n' "$terms" | LC_ALL=C sort -f)
  [ "$terms" = "$sorted" ] || echo "$glossary: terms are not sorted alphabetically"
}

headings() {
  sed 1d "$1" | grep '^#' || true
}

check_adr_structure() {
  [ "$(headings "$1")" = "$(headings "$template")" ] ||
    echo "$1: sections differ from $template"
}

check_adr_placeholders() {
  grep '<' "$template" | grep -v '^# ' | while IFS= read -r line; do
    if grep -Fxq -- "$line" "$1"; then
      echo "$1: unfilled placeholder: $line"
    fi
  done
  grep -n 'NNNN\|YYYY-MM-DD' "$1" | sed "s|^\([0-9]*\):.*|$1:\1: unfilled placeholder|" || true
}

check_adr_status() {
  status=$(section "$1" Status)
  echo "$status" | grep -Eq "$status_pattern" ||
    echo "$1: status must be Proposed, Accepted or Superseded by ADR-NNNN"

  has_note=no
  if grep -q "$note" "$1"; then
    has_note=yes
  fi
  is_proposed=no
  if [ "$status" = Proposed ]; then
    is_proposed=yes
  fi
  [ "$has_note" = "$is_proposed" ] ||
    echo "$1: Proposed ADRs keep the review note, only 'mise run adr-accept' accepts them"
}

check_adrs() {
  expected=1
  for file in $(adr_files); do
    id=$(adr_id "$file")
    want=$(printf '%04d' "$expected")
    expected=$((expected + 1))

    [ "$id" = "$want" ] || echo "$file: expected number $want, ADRs must be numbered in sequence"
    sed -n 1p "$file" | grep -q "^# ADR-$id: [^<]" || echo "$file:1: title must be '# ADR-$id: <title>'"
    check_adr_structure "$file"
    check_adr_placeholders "$file"
    check_adr_status "$file"
  done
}

project_problems() {
  check_wrapping
  check_links
  [ -d "$docs" ] || return 0
  check_new_docs
  check_toc
  check_glossary
  check_adrs
}

check() {
  problems=$(project_problems) || problems="$problems
maintain: project checks failed to run"
  if [ -n "$problems" ]; then
    printf '%s\n' "$problems" >&2
    return 1
  fi
  echo "check: ok"
}

mark_status() {
  set_section "$1" Status "$2"
  edit "$toc" "s|^\(- \[ADR-$(adr_id "$1"): .*\](adr/[^)]*)\) - .*\$|\1 - $2|"
}

superseded_ids() {
  section "$1" Supersedes | grep -o 'ADR-[0-9]\{4\}' | sed 's/ADR-//' || true
}

accept_adr() {
  [ $# -eq 1 ] || fail "usage: mise run adr-accept <number>"
  case $1 in
    '' | *[!0-9]*) fail "ADR number must be digits, got '$1'" ;;
  esac

  id=$(printf '%04d' "$(echo "$1" | sed 's/^0*//')")
  file=$(find_adr "$id")
  [ "$(section "$file" Status)" = Proposed ] || fail "ADR-$id is not Proposed"
  for old_id in $(superseded_ids "$file"); do
    [ "$(section "$(find_adr "$old_id")" Status)" = Accepted ] ||
      fail "ADR-$id supersedes ADR-$old_id, which is not Accepted"
  done

  mark_status "$file" Accepted
  set_section "$file" Date "$(date +%F)"
  edit "$file" "/$note/{N;d;}"

  for old_id in $(superseded_ids "$file"); do
    mark_status "$(find_adr "$old_id")" "Superseded by ADR-$id"
  done

  echo "accepted: ADR-$id"
}

check_staged() {
  git diff --cached --check || fail "fix the whitespace errors or conflict markers above"

  script=$(cd "$(dirname "$0")" && pwd)/$(basename "$0")
  git_dir=$(git rev-parse --absolute-git-dir)
  snapshot=$(mktemp -d)
  trap 'rm -rf "$snapshot"' EXIT

  git checkout-index --all --prefix="$snapshot/"
  (cd "$snapshot" && GIT_DIR=$git_dir GIT_WORK_TREE=$snapshot sh "$script" check)
}

link() {
  [ $# -eq 2 ] || fail "usage: maintain.sh link <target> <link>"
  target=$1
  link=$2

  if [ -L "$link" ]; then
    ln -sfn "$target" "$link"
    echo "updated: $link -> $target"
  elif [ -e "$link" ]; then
    echo "skipped: $link exists and is not a symlink" >&2
  else
    ln -s "$target" "$link"
    echo "linked: $link -> $target"
  fi
}

case ${1:-} in
  check) check ;;
  check-staged) check_staged ;;
  adr-accept)
    shift
    accept_adr "$@"
    ;;
  link)
    shift
    link "$@"
    ;;
  *) fail "usage: maintain.sh check | check-staged | adr-accept <number> | link <target> <link>" ;;
esac
