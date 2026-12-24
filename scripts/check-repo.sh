#!/bin/sh
# Guide check: keeps the nested AGENTS.md guides honest. It catches a missing guide, a missing
# pointer, a guide as long as a manual, and a path that does not exist.
# It cannot catch a guide that is wrong; the review does that.
#
#   sh scripts/check-repo.sh [--root DIR] [--modules DIR]... [--ignore ERE] [--max-root N] [--max-guide N]
#
#   --modules DIR   a modules root: every folder directly under it is one module (repeatable)
#   --ignore ERE    paths to leave out, as a POSIX ERE (test fixtures that are wrong on purpose)
#   --max-root N    most lines in the root AGENTS.md (default 150)
#   --max-guide N   most lines in any nested AGENTS.md (default 80)
#
# Checks, one finding per line as `<check>: <path>: <message>`:
#   root-guide     the root has an AGENTS.md, and it is short enough to be an index
#   pointer        every AGENTS.md has a sibling CLAUDE.md that holds only `@AGENTS.md`
#   module-guide   every module has an AGENTS.md with its parts: Owns, Not here, Recipes, Gate
#   guide-size     no nested guide is longer than --max-guide
#   guide-paths    a path in backticks inside a guide exists (from the guide's folder or the root)
#   links          a relative link in any Markdown file resolves
# Exit: 0 clean, 1 findings, 2 usage error.
set -u

root=.
modules=""
max_root=150
max_guide=80
ignore=""
while [ $# -gt 0 ]; do
  case "$1" in
    --root) root=$2; shift ;;
    --modules) modules="$modules$2
"; shift ;;
    --ignore) ignore=$2; shift ;;
    --max-root) max_root=$2; shift ;;
    --max-guide) max_guide=$2; shift ;;
    *) echo "check-repo: unknown argument $1" >&2; exit 2 ;;
  esac
  shift
done
cd "$root" || exit 2

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
: >"$tmp/fail"
fail() { echo "$1" | tee -a "$tmp/fail"; }

in_git=0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 && in_git=1
if [ $in_git -eq 1 ]; then
  git -c core.quotepath=off ls-files -co --exclude-standard
else
  find . -type f -not -path './.git/*' -not -path '*/node_modules/*' | sed 's|^\./||'
fi | { [ -n "$ignore" ] && grep -Ev -- "$ignore" || cat; } |
  while IFS= read -r f; do [ -f "$f" ] && echo "$f"; done >"$tmp/files"

lines() { wc -l <"$1" | tr -d ' '; }
ignored() { [ $in_git -eq 1 ] && git check-ignore -q "$1" 2>/dev/null; }

# root-guide
if [ -f AGENTS.md ]; then
  n=$(lines AGENTS.md)
  [ "$n" -le "$max_root" ] || fail "root-guide: AGENTS.md: $n lines, the limit is $max_root. Move a rule that holds in one module to that module's guide."
else
  fail "root-guide: AGENTS.md: missing. Start from the root guide template."
fi

# pointer, guide-size, guide-paths
grep -E '(^|/)AGENTS\.md$' "$tmp/files" | while IFS= read -r guide; do
  dir=$(dirname "$guide")
  pointer="$dir/CLAUDE.md"
  if [ ! -f "$pointer" ]; then
    fail "pointer: $pointer: missing. Its only line is @AGENTS.md."
  elif [ "$(tr -d '[:space:]' <"$pointer")" != "@AGENTS.md" ]; then
    fail "pointer: $pointer: holds more than @AGENTS.md. Move the text to AGENTS.md."
  fi

  if [ "$guide" != AGENTS.md ]; then
    n=$(lines "$guide")
    [ "$n" -le "$max_guide" ] || fail "guide-size: $guide: $n lines, the limit is $max_guide. Keep where things live and what was decided; cut general rules."
  fi

  grep -o '`[^`]*`' "$guide" | tr -d '`' |
    grep -E '^[A-Za-z0-9_.-]+(/[A-Za-z0-9_.-]+)*(/|\.[A-Za-z0-9]+)$' | grep '/' | sort -u |
    while IFS= read -r p; do
      [ -e "$dir/$p" ] || [ -e "$p" ] || ignored "$p" || ignored "$dir/$p" ||
        fail "guide-paths: $guide: \`$p\` does not exist."
    done
done

grep -E '(^|/)CLAUDE\.md$' "$tmp/files" | while IFS= read -r pointer; do
  [ -f "$(dirname "$pointer")/AGENTS.md" ] ||
    fail "pointer: $pointer: no AGENTS.md beside it. AGENTS.md is the source at every scope."
done

# module-guide
printf '%s' "$modules" | while IFS= read -r m; do
  [ -n "$m" ] || continue
  [ -d "$m" ] || { fail "module-guide: $m: the modules root does not exist."; continue; }
  [ -f "$m/AGENTS.md" ] || fail "module-guide: $m/AGENTS.md: missing. It holds the rules between modules."
  for d in "$m"/*/; do
    [ -d "$d" ] || continue
    d=${d%/}
    guide="$d/AGENTS.md"
    if [ ! -f "$guide" ]; then
      fail "module-guide: $guide: missing. Every module has a guide."
      continue
    fi
    for part in '^Owns:' '^Not here:' '^## Recipes' '^Gate:'; do
      grep -qE "$part" "$guide" ||
        fail "module-guide: $guide: no line that starts with '$(printf '%s' "$part" | tr -d '^')'."
    done
  done
done

# links
grep -E '\.md$' "$tmp/files" | while IFS= read -r doc; do
  dir=$(dirname "$doc")
  grep -o '\]([^)]*)' "$doc" | sed 's/^](//; s/)$//; s/[[:space:]].*$//; s/#.*$//' | sort -u |
    while IFS= read -r link; do
      case "$link" in
        '' | *://* | mailto:* | *'<'* | *'$'*) continue ;;
        /*) target=".$link" ;;
        *) target="$dir/$link" ;;
      esac
      [ -e "$target" ] || fail "links: $doc: ($link) does not resolve."
    done
done

if [ -s "$tmp/fail" ]; then
  echo "check-repo: $(lines "$tmp/fail") finding(s)"
  exit 1
fi
echo "check-repo: ok"
