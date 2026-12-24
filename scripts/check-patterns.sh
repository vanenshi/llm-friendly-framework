#!/bin/sh
# Forbidden-pattern gate. It turns a written rule into a red build with no linter plugin:
# raw colors outside the token file, a restyled design-system component, an env read outside
# the config module, a suppression comment. Works on any language: it only reads text.
#
#   sh scripts/check-patterns.sh [--file patterns.conf] [--root DIR]
#
# patterns.conf, one stanza per rule:
#
#   [no-raw-color]
#   files  = ^src/.*\.(css|tsx)$          POSIX ERE on the path from the root (required)
#   except = ^src/design/tokens\.css$     paths to leave out (optional)
#   deny   = #[0-9a-fA-F]{6}|oklch\(      POSIX ERE on each line (required)
#   why    = Colors come from tokens.     the fix, shown with each finding (required)
#   max    = 0                            allowed findings; it only goes down (default 0)
#
# `max` is for adoption: set it to today's count, then lower it as the findings are fixed.
# Fewer findings than `max` also fails, with the number to write, so the count cannot rise again.
# Ceiling: line-based. A rule that needs syntax (a class built in a variable) belongs in the
# project's own linter; keep the stanza until that lint rule exists.
# Exit: 0 clean, 1 findings, 2 usage error.
set -u

file=patterns.conf
root=.
while [ $# -gt 0 ]; do
  case "$1" in
    --file) file=$2; shift ;;
    --root) root=$2; shift ;;
    *) echo "check-patterns: unknown argument $1" >&2; exit 2 ;;
  esac
  shift
done
[ -f "$file" ] || { echo "check-patterns: no rule list at $file" >&2; exit 2; }
conf=$(cd "$(dirname "$file")" && pwd)/$(basename "$file")
cd "$root" || exit 2

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git -c core.quotepath=off ls-files -co --exclude-standard
else
  find . -type f -not -path './.git/*' -not -path '*/node_modules/*' | sed 's|^\./||'
fi >"$tmp/files"

fail=0
id="" files="" except="" deny="" why="" max=0

run_rule() {
  [ -n "$id" ] || return 0
  if [ -z "$files" ] || [ -z "$deny" ] || [ -z "$why" ]; then
    echo "check-patterns: [$id] needs files, deny and why" >&2
    exit 2
  fi
  case "$max" in '' | *[!0-9]*) echo "check-patterns: [$id] max must be a whole number, got '$max'" >&2; exit 2 ;; esac
  # grep exits 2 on a regex it cannot read. Without this test a broken rule reads as "no findings".
  for re in "$files" "$deny" "${except:-x}"; do
    printf '' | grep -E -- "$re" >/dev/null 2>&1
    [ $? -le 1 ] || { echo "check-patterns: [$id] cannot read the regex: $re" >&2; exit 2; }
  done
  : >"$tmp/found"
  grep -E -- "$files" "$tmp/files" | { [ -n "$except" ] && grep -Ev -- "$except" || cat; } |
    while IFS= read -r path; do
      [ -f "$path" ] || continue
      grep -nE -- "$deny" "$path" | while IFS= read -r hit; do printf '%s:%s\n' "$path" "$hit"; done >>"$tmp/found"
    done
  count=$(wc -l <"$tmp/found" | tr -d ' ')
  if [ "$count" -gt "$max" ]; then
    fail=1
    while IFS= read -r hit; do printf '%s: %s\n' "$id" "$hit"; done <"$tmp/found" | cut -c1-200
    echo "$id: $count found, $max allowed. $why"
  elif [ "$count" -lt "$max" ]; then
    fail=1
    echo "$id: $count found, $max allowed. Lower max to $count in $file."
  fi
}

while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in
    '' | '#'*) continue ;;
    '['*']')
      run_rule
      id=${line#[}
      id=${id%]}
      files="" except="" deny="" why="" max=0
      ;;
    *=*)
      key=$(printf '%s' "${line%%=*}" | tr -d '[:space:]')
      value=$(printf '%s' "${line#*=}" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
      case "$key" in
        files) files=$value ;;
        except) except=$value ;;
        deny) deny=$value ;;
        why) why=$value ;;
        max) max=$value ;;
        *) echo "check-patterns: [$id] has an unknown key '$key'" >&2; exit 2 ;;
      esac
      ;;
    *) echo "check-patterns: cannot read line: $line" >&2; exit 2 ;;
  esac
done <"$conf"
run_rule

[ $fail -eq 0 ] && echo "check-patterns: ok"
exit $fail
