#!/usr/bin/env bash
# Vérifie localement toutes les adresses web du document, comme l'action
# GitHub « Vérification des liens ».
#
# Usage (depuis n'importe quel dossier) :
#   .github/scripts/check-links.sh                     # toutes les configs versionnées
#   .github/scripts/check-links.sh configs/EPS230.toml # une config précise
#   .github/scripts/check-links.sh --vscode            # la config de l'aperçu VS Code
#
# Avec --vscode, la configuration est lue dans .vscode/settings.json
# (`"config=configs/<nom>.toml"` de `tinymist.typstExtraArgs`), comme pour
# l'aperçu; sans cette ligne, configs/default.toml est utilisé.
#
# Utilise lychee s'il est installé (https://lychee.cli.rs), sinon une
# vérification simplifiée avec curl.
set -uo pipefail
cd "$(dirname "$0")/../.."

if [ "${1:-}" = "--vscode" ]; then
  config=$(grep -oP '"config=\K[^"]+' .vscode/settings.json 2> /dev/null | head -1)
  set -- "${config:-configs/default.toml}"
  echo "Configuration de l'aperçu VS Code : $1"
fi

links=$(mktemp)
trap 'rm -f "$links"' EXIT
.github/scripts/extract-links.sh "$@" > "$links" || exit 1
echo "$(wc -l < "$links") adresses uniques trouvées"
status=0

echo
echo "== Pages web"
if command -v lychee > /dev/null; then
  lychee --config .github/lychee.toml "$links" || status=1
else
  echo "(lychee n'est pas installé : vérification simplifiée avec curl)"
  broken=$(grep -vE 'youtube\.com|youtu\.be' "$links" \
    | xargs -P 16 -I{} curl -s -o /dev/null -L --max-time 30 \
      -A "Mozilla/5.0" -w "%{http_code} {}\n" {} \
    | grep -vE '^(2[0-9][0-9]|429) ' \
    | sed 's/^000 /injoignable /')
  if [ -n "$broken" ]; then
    echo "$broken"
    status=1
  else
    echo "Toutes les pages répondent."
  fi
fi

echo
echo "== Vidéos YouTube"
python3 .github/scripts/check-youtube.py "$links" || status=1

exit $status
