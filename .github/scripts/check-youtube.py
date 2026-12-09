#!/usr/bin/env python3
"""Vérifie que les vidéos YouTube d'une liste d'adresses sont encore visibles.

YouTube répond « 200 OK » même pour une vidéo supprimée ou privée : un simple
vérificateur de liens ne voit donc rien. On interroge plutôt :
  1. l'API oEmbed : 200 = vidéo publique, 404/400 = vidéo inexistante;
     401 = ambigu (vidéo privée, ou propriétaire ayant interdit l'intégration);
  2. en cas d'ambiguïté, la page de la vidéo, dont le champ
     `playabilityStatus` indique si elle peut être lue.
Si YouTube bloque la requête (anti-robot), la vidéo est signalée en
avertissement sans faire échouer la vérification.

Usage : check-youtube.py liens.txt   (une adresse par ligne)
Code de sortie 1 si au moins une vidéo est introuvable.
"""

import json
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

ID_PATTERN = re.compile(
    r"(?:youtube\.com/(?:watch\?(?:.*&)?v=|shorts/|embed/|live/)|youtu\.be/)"
    r"([\w-]{11})"
)
HEADERS = {
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 "
    "(KHTML, like Gecko) Chrome/120.0 Safari/537.36",
    "Accept-Language": "en-US,en;q=0.9",
    "Cookie": "CONSENT=YES+1",
}


def fetch(url):
    request = urllib.request.Request(url, headers=HEADERS)
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            return response.status, response.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as error:
        return error.code, ""


def check(video_id):
    """Renvoie (état, détail), état valant « ok », « broken » ou « unknown »."""
    watch = f"https://www.youtube.com/watch?v={video_id}"
    status, _ = fetch(
        "https://www.youtube.com/oembed?format=json&url="
        + urllib.parse.quote(watch, safe="")
    )
    if status == 200:
        return "ok", ""
    if status in (400, 404):
        return "broken", "vidéo inexistante ou supprimée"

    status, page = fetch(watch)
    match = re.search(r'"playabilityStatus":(\{.*?\})\s*,\s*"', page)
    if status != 200 or not match:
        return "unknown", f"réponse inattendue de YouTube (HTTP {status})"
    playability = match.group(1)
    state = re.search(r'"status":"(\w+)"', playability)
    reason = re.search(r'"reason":"((?:[^"\\]|\\.)*)"', playability)
    state = state.group(1) if state else "?"
    reason = json.loads(f'"{reason.group(1)}"') if reason else ""
    if state == "OK":
        return "ok", ""
    if "bot" in reason.lower():
        return "unknown", f"vérification anti-robot de YouTube ({reason})"
    if state == "LOGIN_REQUIRED" and "private" not in reason.lower():
        return "ok", f"connexion requise, par ex. restriction d'âge ({reason})"
    return "broken", f"{state} : {reason}"


def main():
    with open(sys.argv[1], encoding="utf-8") as file:
        urls = [line.strip() for line in file if line.strip()]

    videos = {}
    for url in urls:
        match = ID_PATTERN.search(url)
        if match:
            videos.setdefault(match.group(1), []).append(url)

    rows, broken = [], 0
    for video_id, sources in sorted(videos.items()):
        state, detail = check(video_id)
        broken += state == "broken"
        icon = {"ok": "✅", "broken": "❌", "unknown": "⚠️"}[state]
        print(f"{icon} {sources[0]} {detail}".rstrip())
        if state != "ok":
            rows.append(f"| {icon} | {sources[0]} | {detail} |")

    summary = [f"## Vidéos YouTube : {len(videos)} vérifiées, {broken} introuvable(s)"]
    if rows:
        summary += ["", "| | Adresse | Détail |", "|---|---|---|", *rows]
    if path := os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(path, "a", encoding="utf-8") as file:
            file.write("\n".join(summary) + "\n")
    print(summary[0])
    sys.exit(1 if broken else 0)


if __name__ == "__main__":
    main()
