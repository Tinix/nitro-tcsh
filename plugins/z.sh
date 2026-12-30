#!/bin/sh
# nitro-tcsh helper: find the closest directory matching the pattern
# Names starting with the pattern win over partial matches, then the shortest path.

pattern="*$(printf '%s*' "$@")"
dir=$(find "$HOME" -maxdepth 4 \
  \( -name '.*' -o -name node_modules -o -name deps -o -name _build -o -name target \) -prune \
  -o -type d -iname "$pattern" -print |
  Z_PREFIX="$1" awk -F/ '
    BEGIN { prefix = tolower(ENVIRON["Z_PREFIX"]) }
    { print (index(tolower($NF), prefix) == 1 ? 0 : 1), length($0), $0 }
  ' | sort -k1,1n -k2,2n | head -n 1 | cut -d' ' -f3-)

if [ -n "$dir" ]; then
  echo "$dir"
else
  echo "not found: $*" >&2
  echo .
fi
