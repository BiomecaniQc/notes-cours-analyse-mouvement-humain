#!/usr/bin/env bash
# Checks every web address of the document locally, like the "Link check"
# GitHub action.
#
# Usage (from any folder):
#   .github/scripts/check-links.sh                     # all tracked configs
#   .github/scripts/check-links.sh configs/EPS230.toml # a single config
#   .github/scripts/check-links.sh --vscode            # the VS Code preview config
#
# With --vscode, the configuration is read from .vscode/settings.json
# (`"config=configs/<name>.toml"` in `tinymist.typstExtraArgs`), as for the
# preview; without that line, configs/default.toml is used.
#
# Uses lychee if it is installed (https://lychee.cli.rs), otherwise a
# simplified check with curl.
set -uo pipefail
cd "$(dirname "$0")/../.."

if [ "${1:-}" = "--vscode" ]; then
  config=$(grep -oP '"config=\K[^"]+' .vscode/settings.json 2> /dev/null | head -1)
  set -- "${config:-configs/default.toml}"
  echo "VS Code preview configuration: $1"
fi

links=$(mktemp)
trap 'rm -f "$links"' EXIT
.github/scripts/extract-links.sh "$@" > "$links" || exit 1
echo "$(wc -l < "$links") unique addresses found"
status=0

echo
echo "== Web pages"
if command -v lychee > /dev/null; then
  lychee --config .github/lychee.toml "$links" || status=1
else
  echo "(lychee is not installed: simplified check with curl)"
  broken=$(grep -vE 'youtube\.com|youtu\.be' "$links" \
    | xargs -P 16 -I{} curl -s -o /dev/null -L --max-time 30 \
      -A "Mozilla/5.0" -w "%{http_code} {}\n" {} \
    | grep -vE '^(2[0-9][0-9]|429) ' \
    | sed 's/^000 /unreachable /')
  if [ -n "$broken" ]; then
    echo "$broken"
    status=1
  else
    echo "All pages respond."
  fi
fi

echo
echo "== YouTube videos"
python3 .github/scripts/check-youtube.py "$links" || status=1

exit $status
