#!/bin/sh
# The gate runner. `gates.conf` is the only gate list: people, agents, hooks and CI all run this.
#
#   sh scripts/gates.sh                  the merge set: every gate without the `deferred` tag
#   sh scripts/gates.sh all              every gate, deferred ones too
#   sh scripts/gates.sh fast unit        only gates whose name or tag is `fast` or `unit`
#   sh scripts/gates.sh --skip e2e       every gate (deferred too) but the named ones
#   sh scripts/gates.sh --list           print the gates, run nothing
#   sh scripts/gates.sh --file <path>    read another gate list
#
# gates.conf, one gate per line:   name | tags | command
#   tags: comma list or `-`. `block` = a failure ends the run. `deferred` = not in the merge set.
#   Any other tag is a subset name you choose (`fast`, `static`).
#   The command runs with `sh -c` from the folder of gates.conf. It may contain `|`.
#
# A gate passes only when its command exits 0. Exit: 0 all green, 1 a gate failed, 2 usage error.
set -u

file=gates.conf
list=0
selectors=""
skips=""
while [ $# -gt 0 ]; do
  case "$1" in
    --file) [ $# -ge 2 ] || { echo "gates: --file needs a path" >&2; exit 2; }; file=$2; shift ;;
    --skip) [ $# -ge 2 ] || { echo "gates: --skip needs a gate name" >&2; exit 2; }; skips="$skips $2"; shift ;;
    --list) list=1 ;;
    -*) echo "gates: unknown option $1" >&2; exit 2 ;;
    *) selectors="$selectors $1" ;;
  esac
  shift
done

[ -f "$file" ] || { echo "gates: no gate list at $file" >&2; exit 2; }
cd "$(dirname "$file")" || exit 2
file=$(basename "$file")

trim() { printf '%s' "$1" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//'; }
has() { case " $1 " in *" $2 "*) return 0 ;; esac; return 1; }

# Pass 1: every name and tag, so a typo in a selector is an error and never a silent pass.
names=""
known=""
while IFS='|' read -r name tags cmd || [ -n "$name" ]; do
  name=$(trim "$name")
  case "$name" in '' | '#'*) continue ;; esac
  if [ -z "$(trim "$cmd")" ]; then echo "gates: '$name' has no command (name | tags | command)" >&2; exit 2; fi
  if has "$names" "$name"; then echo "gates: '$name' is listed twice" >&2; exit 2; fi
  names="$names $name"
  known="$known $name $(trim "$tags" | tr ',' ' ')"
done <"$file"

for s in $selectors $skips; do
  [ "$s" = all ] && continue
  has "$known" "$s" || { echo "gates: no gate or tag named '$s' in $file" >&2; exit 2; }
done
for s in $skips; do
  has "$names" "$s" || { echo "gates: --skip takes a gate name, and '$s' is a tag" >&2; exit 2; }
done

# Pass 2: select and run. The list is on fd 3 so a gate command never reads it as stdin.
ok=0
failed=0
ran=0
summary=""
stopped=""
while IFS='|' read -r name tags cmd <&3 || [ -n "$name" ]; do
  name=$(trim "$name")
  case "$name" in '' | '#'*) continue ;; esac
  tags=" $(trim "$tags" | tr ',' ' ') "
  cmd=$(trim "$cmd")

  pick=0
  if [ -z "$selectors" ] && [ -z "$skips" ]; then
    has "$tags" deferred || pick=1
  elif [ -z "$selectors" ] || has "$selectors" all; then
    pick=1
  else
    for s in $selectors; do
      if [ "$s" = "$name" ] || has "$tags" "$s"; then pick=1; fi
    done
  fi
  has "$skips" "$name" && pick=0
  [ $pick -eq 1 ] || continue

  ran=$((ran + 1))
  if [ $list -eq 1 ]; then
    printf '%-20s %-22s %s\n' "$name" "$(trim "$tags" | tr ' ' ',')" "$cmd"
    continue
  fi

  printf '\n> %s: %s\n' "$name" "$cmd"
  start=$(date +%s)
  sh -c "$cmd" </dev/null
  code=$?
  took=$(($(date +%s) - start))
  if [ $code -eq 0 ]; then
    ok=$((ok + 1))
    summary="$summary
  ok    $name (${took}s)"
  else
    failed=$((failed + 1))
    summary="$summary
  FAIL  $name (exit $code, ${took}s)"
    if has "$tags" block; then
      stopped=$name
      break
    fi
  fi
done 3<"$file"

if [ $ran -eq 0 ]; then echo "gates: the selection matches no gate" >&2; exit 2; fi
[ $list -eq 1 ] && exit 0

printf '\ngates: %s ok, %s failed%s\n' "$ok" "$failed" "$summary"
[ -n "$stopped" ] && echo "gates: '$stopped' is a blocking gate, so the run stopped there"
[ $failed -eq 0 ]
