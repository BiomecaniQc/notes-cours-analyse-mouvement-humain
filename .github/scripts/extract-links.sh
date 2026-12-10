#!/usr/bin/env bash
# Lists (without duplicates) every web address of the compiled document.
#
# Rather than searching the sources for "http", the compiled document is
# queried (`typst eval` on `query(link)`): this gives exactly the links the
# reader will see, including those built by functions (videos, shared
# variables) or inserted from a configuration, and none of those that are
# commented out.
#
# Usage (from any folder):
#   .github/scripts/extract-links.sh                     # all tracked configs
#   .github/scripts/extract-links.sh configs/EPS230.toml # a single config
set -euo pipefail
cd "$(dirname "$0")/../.."

if [ $# -gt 0 ]; then
  configs=("$@")
else
  mapfile -t configs < <(ls configs/*.toml | grep -v '\.local\.toml$')
fi

for config in "${configs[@]}"; do
  echo "Extracting links: $config" >&2
  # The mannequin rendering has no effect on the links: "none" makes the
  # compilation much faster.
  typst eval --in main.typ --format json \
    --input config="$config" --input mannequin-render=none \
    'query(link).map(it => it.dest).filter(d => type(d) == str and d.starts-with(regex("https?://"))).join("\n")' \
    | python3 -c 'import json, sys; print(json.load(sys.stdin))'
done | sort -u
