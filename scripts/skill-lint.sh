#!/usr/bin/env bash
# skill-lint: validate every SKILL.md in the repo.
# Checks: frontmatter opens the file; has name: and description:;
# name matches its folder; relative links resolve.
set -u
root="$(cd "$(dirname "$0")/.." && pwd)"
fail=0
while IFS= read -r skill; do
  dir="$(basename "$(dirname "$skill")")"
  head -1 "$skill" | grep -q '^---$' || { echo "FAIL $skill: no frontmatter"; fail=1; }
  name="$(awk -F': *' '/^name:/{print $2; exit}' "$skill")"
  grep -q '^description:' "$skill" || { echo "FAIL $skill: no description"; fail=1; }
  [ "$name" = "$dir" ] || { echo "FAIL $skill: name '$name' != folder '$dir'"; fail=1; }
  while IFS= read -r link; do
    [ -z "$link" ] && continue
    [ -f "$(dirname "$skill")/$link" ] || { echo "FAIL $skill: broken link $link"; fail=1; }
  done < <(grep -oE '\]\((\./)?[A-Za-z0-9_./-]+\.(md|sh)\)' "$skill" | sed 's/](\(.*\))/\1/')
done < <(find "$root" -name SKILL.md -not -path '*/.git/*')
if [ "$fail" = 0 ]; then echo "OK: all skills pass"; else exit 1; fi
