#!/bin/sh
# Skill check for this repository: every skill can be found and knows when not to fire.
#   - skills/<name>/SKILL.md exists and its `name:` equals the folder name
#   - its description has a trigger ("Use when") and a skip clause ("Skip")
# Exit: 0 clean, 1 findings.
set -u
cd "$(dirname "$0")/.." || exit 2
bad=0
for dir in skills/*/; do
  name=$(basename "$dir")
  file="$dir"SKILL.md
  if [ ! -f "$file" ]; then echo "skills: $file: missing"; bad=1; continue; fi
  got=$(sed -n 's/^name:[[:space:]]*//p' "$file" | head -n 1)
  [ "$got" = "$name" ] || { echo "skills: $file: name is '$got', the folder is '$name'"; bad=1; }
  desc=$(sed -n 's/^description:[[:space:]]*//p' "$file" | head -n 1)
  case "$desc" in *"Use when"*) ;; *) echo "skills: $file: the description has no 'Use when'"; bad=1 ;; esac
  case "$desc" in *"Skip"*) ;; *) echo "skills: $file: the description has no 'Skip' clause"; bad=1 ;; esac
done
[ $bad -eq 0 ] && echo "check-skills: ok"
exit $bad
