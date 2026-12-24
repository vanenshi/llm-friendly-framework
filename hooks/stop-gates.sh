#!/bin/sh
# Stop hook: before the agent ends its turn, run the `fast` gates of the project.
#
# Why: a pre-push hook or CI reports a red gate after the agent said "done". Blocking the stop
# hands the failure back while the context that produced it is still loaded.
#
# Contract:
#   - Root: the git root of the hook input's `cwd` (or that folder). No gates.conf there, or no
#     gate tagged `fast` -> exit 0. A gate list that cannot be read blocks, like a red gate.
#   - Red -> exit 2 with the tail of the output on stderr (the agent keeps the turn).
#   - Ceiling: when `stop_hook_active` is set it exits 0, so a gate the agent cannot fix never
#     loops. The full gate run before merge stays the hard gate; this hook is the early one.
set -u
input=$(cat)

case "$input" in *'"stop_hook_active":true'* | *'"stop_hook_active": true'*) exit 0 ;; esac

cwd=$(printf '%s' "$input" | sed -n 's/.*"cwd"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p')
[ -n "$cwd" ] && cd "$cwd" 2>/dev/null
top=$(git rev-parse --show-toplevel 2>/dev/null) && cd "$top"
[ -f gates.conf ] || exit 0

runner=scripts/gates.sh
[ -f "$runner" ] || runner="$(dirname "$0")/../scripts/gates.sh"

out=$(sh "$runner" fast 2>&1)
code=$?
[ $code -eq 0 ] && exit 0
case "$out" in *"no gate or tag named 'fast'"*) exit 0 ;; esac

{
  echo "The fast gates are red, or gates.conf cannot be read. Fix the cause; do not weaken or skip a gate."
  printf '%s\n' "$out" | tail -n 40
} >&2
exit 2
