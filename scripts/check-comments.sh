#!/usr/bin/env bash
# Ratchet: comments are banned; files may only keep what .comment-baseline allows.
# Usage: scripts/check-comments.sh [--update]
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
baseline=.comment-baseline

list_comments() {
  awk -v json="$2" '
    {
      line = $0
      gsub(/"[^"]*"/, "\"\"", line)
      if (line ~ /# yaml-language-server/) next
      if (line ~ /^[[:space:]]*(-[[:space:]]+)?uses:.*# (v?[0-9][0-9A-Za-z.-]*|main)$/) next
      if (line ~ /(^|[[:space:]])#/ || (json == "1" && line ~ /(^|[[:space:]])\/\//)) print FNR ": " $0
    }
  ' "$1"
}

declare -A actual
while IFS= read -r file; do
  json=0
  [[ $file == *.json ]] && json=1
  n=$(list_comments "$file" "$json" | wc -l)
  ((n > 0)) && actual[$file]=$n
done < <(git ls-files '*.nix' '*.yml' '*.yaml' '*.json')

if [[ ${1:-} == --update ]]; then
  for f in "${!actual[@]}"; do echo "$f ${actual[$f]}"; done | sort > "$baseline"
  exit 0
fi

declare -A allowed
if [[ -f $baseline ]]; then
  while read -r f n; do allowed[$f]=$n; done < "$baseline"
fi

status=0
for f in "${!actual[@]}"; do
  if ((actual[$f] > ${allowed[$f]:-0})); then
    echo "::error file=$f::${actual[$f]} comment(s), baseline allows ${allowed[$f]:-0}"
    json=0
    [[ $f == *.json ]] && json=1
    list_comments "$f" "$json" | sed "s|^|  $f:|"
    status=1
  fi
done
for f in "${!allowed[@]}"; do
  if ((${actual[$f]:-0} < allowed[$f])); then
    echo "::error file=$f::baseline allows ${allowed[$f]} but only ${actual[$f]:-0} remain; run scripts/check-comments.sh --update"
    status=1
  fi
done
exit $status
