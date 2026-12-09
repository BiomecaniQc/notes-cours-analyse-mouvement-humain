#!/usr/bin/env bash
# Liste (sans doublons) toutes les adresses web du document compilé.
#
# Plutôt que de chercher des « http » dans les sources, on interroge le
# document compilé (`typst eval` sur la requête `query(link)`) : on obtient
# exactement les liens que le lecteur verra, y compris ceux construits par des fonctions (vidéos,
# variables communes) ou insérés depuis une configuration, et sans ceux qui
# sont en commentaire.
#
# Usage (depuis n'importe quel dossier) :
#   .github/scripts/extract-links.sh                     # toutes les configs versionnées
#   .github/scripts/extract-links.sh configs/EPS230.toml # une config précise
set -euo pipefail
cd "$(dirname "$0")/../.."

if [ $# -gt 0 ]; then
  configs=("$@")
else
  mapfile -t configs < <(ls configs/*.toml | grep -v '\.local\.toml$')
fi

for config in "${configs[@]}"; do
  echo "Extraction des liens : $config" >&2
  # Le rendu du mannequin n'a aucun effet sur les liens : « none » accélère
  # beaucoup la compilation.
  typst eval --in main.typ --format json \
    --input config="$config" --input mannequin-render=none \
    'query(link).map(it => it.dest).filter(d => type(d) == str and d.starts-with(regex("https?://"))).join("\n")' \
    | python3 -c 'import json, sys; print(json.load(sys.stdin))'
done | sort -u
