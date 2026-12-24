#!/bin/sh
# Proves each script goes red on a bad repo and green on a good one. Run: sh scripts/test.sh
set -u
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pass=0
bad=0

# expect <label> <exit code> <text the output must hold, or ''> <command...>
expect() {
  label=$1 want=$2 text=$3
  shift 3
  out=$("$@" 2>&1)
  code=$?
  if [ "$code" -ne "$want" ]; then
    bad=$((bad + 1))
    printf 'FAIL %s: exit %s, wanted %s\n%s\n' "$label" "$code" "$want" "$out"
  elif [ -n "$text" ] && ! printf '%s' "$out" | grep -qF -- "$text"; then
    bad=$((bad + 1))
    printf 'FAIL %s: output lacks "%s"\n%s\n' "$label" "$text" "$out"
  else
    pass=$((pass + 1))
  fi
}

# ---------- gates.sh ----------
g=$tmp/gates
mkdir -p "$g"
cat >"$g/gates.conf" <<'EOF'
# name | tags | command
lint   | fast          | echo lint-ran
pipe   | fast          | printf 'a\nb\n' | grep -q b
unit   | -             | echo unit-ran
slow   | deferred      | echo slow-ran
EOF
expect "gates: merge set is green" 0 "3 ok, 0 failed" sh "$here/gates.sh" --file "$g/gates.conf"
expect "gates: merge set leaves deferred out" 0 "unit-ran" sh "$here/gates.sh" --file "$g/gates.conf"
out=$(sh "$here/gates.sh" --file "$g/gates.conf" 2>&1)
case "$out" in *slow-ran*) bad=$((bad + 1)); echo "FAIL gates: a deferred gate ran in the merge set" ;; *) pass=$((pass + 1)) ;; esac
expect "gates: all runs deferred too" 0 "4 ok" sh "$here/gates.sh" --file "$g/gates.conf" all
expect "gates: a tag selects its gates" 0 "2 ok" sh "$here/gates.sh" --file "$g/gates.conf" fast
expect "gates: --skip runs the rest" 0 "3 ok" sh "$here/gates.sh" --file "$g/gates.conf" --skip unit
expect "gates: a typo is an error" 2 "no gate or tag named 'lnit'" sh "$here/gates.sh" --file "$g/gates.conf" lnit
expect "gates: --list runs nothing" 0 "echo unit-ran" sh "$here/gates.sh" --file "$g/gates.conf" --list

cat >"$g/red.conf" <<'EOF'
first  | -     | exit 3
second | -     | echo second-ran
EOF
expect "gates: a red gate fails the run" 1 "FAIL  first (exit 3" sh "$here/gates.sh" --file "$g/red.conf"
expect "gates: the rest still run" 1 "second-ran" sh "$here/gates.sh" --file "$g/red.conf"
cat >"$g/block.conf" <<'EOF'
first  | block | exit 1
second | -     | echo second-ran
EOF
expect "gates: a blocking gate stops the run" 1 "blocking gate" sh "$here/gates.sh" --file "$g/block.conf"
printf 'only | - | exit 1' >"$g/nonl.conf"
expect "gates: a last line without a newline still runs" 1 "FAIL  only" sh "$here/gates.sh" --file "$g/nonl.conf"
expect "gates: no gate list is an error" 2 "no gate list" sh "$here/gates.sh" --file "$g/none.conf"

# ---------- check-repo.sh ----------
r=$tmp/repo
mkdir -p "$r/src/modules/orders" "$r/src/modules/billing" "$r/docs"
cat >"$r/AGENTS.md" <<'EOF'
# Shop
See `src/modules/AGENTS.md` and [the docs](docs/notes.md).
EOF
echo '@AGENTS.md' >"$r/CLAUDE.md"
echo 'notes' >"$r/docs/notes.md"
echo '# modules' >"$r/src/modules/AGENTS.md"
echo '@AGENTS.md' >"$r/src/modules/CLAUDE.md"
for m in orders billing; do
  cat >"$r/src/modules/$m/AGENTS.md" <<'EOF'
# module guide
Owns: one area.
Not here: the rest.
## Recipes
1. Do it.
Gate: `sh scripts/gates.sh fast`
EOF
  echo '@AGENTS.md' >"$r/src/modules/$m/CLAUDE.md"
done
check() { sh "$here/check-repo.sh" --root "$r" --modules src/modules "$@"; }
expect "repo: a good repo is green" 0 "check-repo: ok" check

rm "$r/src/modules/billing/CLAUDE.md"
expect "repo: a guide without a pointer" 1 "pointer: src/modules/billing/CLAUDE.md: missing" check
echo 'Extra rules here' >"$r/src/modules/billing/CLAUDE.md"
expect "repo: a pointer with text" 1 "holds more than @AGENTS.md" check
echo '@AGENTS.md' >"$r/src/modules/billing/CLAUDE.md"

mkdir "$r/src/modules/wallet"
expect "repo: a module without a guide" 1 "module-guide: src/modules/wallet/AGENTS.md: missing" check
rmdir "$r/src/modules/wallet"

grep -v '^Not here:' "$r/src/modules/orders/AGENTS.md" >"$r/x" && mv "$r/x" "$r/src/modules/orders/AGENTS.md"
expect "repo: a guide without a part" 1 "no line that starts with 'Not here:'" check
echo 'Not here: the rest.' >>"$r/src/modules/orders/AGENTS.md"

echo 'See `server/gone.ts`.' >>"$r/src/modules/orders/AGENTS.md"
expect "repo: a stale path in a guide" 1 'guide-paths: src/modules/orders/AGENTS.md: `server/gone.ts`' check
mkdir "$r/src/modules/orders/server" && : >"$r/src/modules/orders/server/gone.ts"
expect "repo: the path exists again" 0 "check-repo: ok" check

expect "repo: a guide over the size limit" 1 "guide-size: src/modules/orders/AGENTS.md" check --max-guide 3
expect "repo: a root over the size limit" 1 "root-guide: AGENTS.md" check --max-root 1

echo '[gone](docs/gone.md) and [web](https://example.com) and [top](#top)' >>"$r/docs/notes.md"
expect "repo: a dead link" 1 "links: docs/notes.md: (docs/gone.md)" check
expect "repo: --ignore leaves a path out" 0 "check-repo: ok" check --ignore '^docs/notes\.md$'

# ---------- check-patterns.sh ----------
p=$tmp/patterns
mkdir -p "$p/src/ui" "$p/src/design"
echo '.card { color: #ff0000; }' >"$p/src/ui/card.css"
echo ':root { --brand: #ff0000; }' >"$p/src/design/tokens.css"
cat >"$p/patterns.conf" <<'EOF'
[no-raw-color]
files  = ^src/.*\.css$
except = ^src/design/tokens\.css$
deny   = #[0-9a-fA-F]{6}|oklch\(
why    = Colors come from tokens.
EOF
patterns() { sh "$here/check-patterns.sh" --root "$p" --file "$p/patterns.conf"; }
expect "patterns: a finding is red" 1 "no-raw-color: src/ui/card.css:1:" patterns
expect "patterns: the fix is shown" 1 "Colors come from tokens." patterns
echo 'max = 1' >>"$p/patterns.conf"
expect "patterns: the baseline holds" 0 "check-patterns: ok" patterns
echo '.card { color: var(--brand); }' >"$p/src/ui/card.css"
expect "patterns: the baseline only goes down" 1 "Lower max to 0" patterns
sed 's/^max = 1$/max = 0/' "$p/patterns.conf" >"$p/x" && mv "$p/x" "$p/patterns.conf"
expect "patterns: a clean tree is green" 0 "check-patterns: ok" patterns
printf '.a { color: #00ff00 }\n' >"$p/src/ui/we|ird é.css"
expect "patterns: an odd file name is still read" 1 "we|ird é.css:1:" patterns
rm "$p/src/ui/we|ird é.css"
printf '[bad]\nfiles = ^src/\ndeny = (\nwhy = x\n' >"$p/bad.conf"
expect "patterns: a broken regex is an error" 2 "cannot read the regex" sh "$here/check-patterns.sh" --root "$p" --file "$p/bad.conf"
printf '[bad]\nfiles = ^src/\ndeny = zzz\nwhy = x\nmax = 1 # today\n' >"$p/bad.conf"
expect "patterns: max must be a number" 2 "whole number" sh "$here/check-patterns.sh" --root "$p" --file "$p/bad.conf"
echo 'colour = red' >>"$p/patterns.conf"
expect "patterns: an unknown key is an error" 2 "unknown key" patterns

# ---------- stop hook ----------
h=$tmp/hook
mkdir -p "$h/scripts"
cp "$here/gates.sh" "$h/scripts/gates.sh"
hook() { printf '%s' "$1" | sh "$here/../hooks/stop-gates.sh"; }
expect "hook: no gate list, no block" 0 "" hook "{\"cwd\":\"$h\"}"
echo 'lint | fast | echo boom >&2; exit 1' >"$h/gates.conf"
expect "hook: a red fast gate blocks the stop" 2 "boom" hook "{\"cwd\":\"$h\"}"
expect "hook: the second stop is let through" 0 "" hook "{\"cwd\":\"$h\",\"stop_hook_active\":true}"
echo 'lint | fast | true' >"$h/gates.conf"
expect "hook: green gates let the stop through" 0 "" hook "{\"cwd\":\"$h\"}"
printf 'a | fast | true\na | fast | true\n' >"$h/gates.conf"
expect "hook: a gate list that cannot be read blocks" 2 "listed twice" hook "{\"cwd\":\"$h\"}"
echo 'unit | - | exit 1' >"$h/gates.conf"
expect "hook: no fast subset, no block" 0 "" hook "{\"cwd\":\"$h\"}"

echo "test: $pass passed, $bad failed"
[ $bad -eq 0 ]
