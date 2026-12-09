#!/usr/bin/env python3
"""Vérifie les liens http(s) des sources du document et produit un rapport.

Utilisation :
    python .github/scripts/check_links.py --output rapport-liens.md

Les liens sont extraits des fichiers .typ, .toml et .md (les commentaires
Typst sont ignorés). Chaque adresse est classée :

- valide       : le serveur répond correctement;
- brisé        : page introuvable (404, 410), domaine inexistant, vidéo
                 YouTube supprimée, etc.;
- à vérifier   : le serveur refuse les robots ou ne répond pas (403, 429,
                 5xx, délai dépassé) : à ouvrir à la main dans un navigateur.

Les vidéos YouTube sont vérifiées par l'API oEmbed, car la page d'une vidéo
supprimée répond quand même « 200 OK ».

Le script se termine avec le code 1 s'il y a au moins un lien brisé.
Aucune dépendance hors de la bibliothèque standard.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import socket
import ssl
import sys
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from collections import defaultdict
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass, field
from datetime import datetime, timezone
from pathlib import Path

EXTENSIONS = {".typ", ".toml", ".md"}
IGNORED_DIRS = {".git", "node_modules", ".direnv", "_things"}

USER_AGENT = "Mozilla/5.0 (compatible; verification-liens/1.0)"
TIMEOUT = 20  # secondes
RETRIES = 2  # tentatives supplémentaires en cas d'erreur passagère
MAX_WORKERS = 8
PER_HOST = 2  # requêtes simultanées par domaine
HOST_DELAY = 0.3  # pause (s) après chaque requête sur un même domaine

URL_RE = re.compile(r"""https?://[^\s"'<>\[\]{}`|^]+""")
YOUTUBE_ID_RE = re.compile(
    r"(?:youtu\.be/|youtube\.com/(?:watch\?(?:.*&)?v=|shorts/|embed/|live/))"
    r"([A-Za-z0-9_-]{11})"
)

OK, BROKEN, UNSURE = "valide", "brisé", "à vérifier"


@dataclass
class Result:
    url: str
    state: str = OK
    detail: str = ""
    locations: list[tuple[str, int]] = field(default_factory=list)


# --------------------------------------------------------------------------
# Extraction des liens
# --------------------------------------------------------------------------


def strip_typst_comments(text: str) -> str:
    """Remplace les commentaires Typst par des espaces (lignes conservées)."""
    out = []
    i, n = 0, len(text)
    in_string = False
    while i < n:
        c = text[i]
        two = text[i : i + 2]
        if in_string:
            out.append(c)
            if c == "\\" and i + 1 < n:
                out.append(text[i + 1])
                i += 2
                continue
            if c == '"' or c == "\n":
                in_string = False
            i += 1
        elif c == '"':
            in_string = True
            out.append(c)
            i += 1
        elif two == "//" and (i == 0 or text[i - 1] != ":"):
            # Commentaire de ligne (« :// » fait partie d'une adresse).
            while i < n and text[i] != "\n":
                out.append(" ")
                i += 1
        elif two == "/*":
            end = text.find("*/", i + 2)
            end = n if end == -1 else end + 2
            out.append(re.sub(r"[^\n]", " ", text[i:end]))
            i = end
        else:
            out.append(c)
            i += 1
    return "".join(out)


def clean_url(url: str, is_typst: bool) -> str:
    if is_typst:
        url = re.sub(r"\\(.)", r"\1", url)  # échappements Typst : \_ -> _
    # Ponctuation finale qui appartient à la phrase, pas à l'adresse.
    while url and url[-1] in ".,;:!?*_":
        url = url[:-1]
    # Parenthèse fermante sans parenthèse ouvrante : « (https://exemple.org) ».
    while url.endswith(")") and url.count(")") > url.count("("):
        url = url[:-1].rstrip(".,;:!?")
    return url


def collect_links(root: Path) -> dict[str, list[tuple[str, int]]]:
    links: dict[str, list[tuple[str, int]]] = defaultdict(list)
    for path in sorted(root.rglob("*")):
        if not path.is_file() or path.suffix not in EXTENSIONS:
            continue
        rel = path.relative_to(root)
        if any(part in IGNORED_DIRS for part in rel.parts):
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        is_typst = path.suffix == ".typ"
        if is_typst:
            text = strip_typst_comments(text)
        for lineno, line in enumerate(text.splitlines(), start=1):
            for match in URL_RE.finditer(line):
                url = clean_url(match.group(0), is_typst)
                place = (rel.as_posix(), lineno)
                if urllib.parse.urlsplit(url).hostname and place not in links[url]:
                    links[url].append(place)
    return links


# --------------------------------------------------------------------------
# Vérification
# --------------------------------------------------------------------------

_host_locks: dict[str, threading.Semaphore] = defaultdict(
    lambda: threading.Semaphore(PER_HOST)
)
_host_locks_guard = threading.Lock()


def _host_lock(host: str) -> threading.Semaphore:
    with _host_locks_guard:
        return _host_locks[host]


def _request_url(url: str) -> str:
    """Adresse réellement demandée : sans fragment, caractères non ASCII encodés."""
    parts = urllib.parse.urlsplit(url)
    host = parts.hostname.encode("idna").decode("ascii")
    netloc = host + (f":{parts.port}" if parts.port else "")
    safe = "/%:@!$&'()*+,;=~-._"
    return urllib.parse.urlunsplit((
        parts.scheme,
        netloc,
        urllib.parse.quote(parts.path, safe=safe),
        urllib.parse.quote(parts.query, safe=safe + "?"),
        "",
    ))


def fetch(url: str) -> tuple[int | None, str, bytes]:
    """Retourne (code HTTP, message d'erreur, début du corps)."""
    request = urllib.request.Request(
        _request_url(url),
        headers={
            "User-Agent": USER_AGENT,
            "Accept": "text/html,application/xhtml+xml,*/*;q=0.8",
            "Accept-Language": "fr-CA,fr;q=0.9,en;q=0.5",
        },
    )
    host = urllib.parse.urlsplit(url).hostname or ""
    with _host_lock(host):
        try:
            with urllib.request.urlopen(request, timeout=TIMEOUT) as response:
                return response.status, "", response.read(4096)
        except urllib.error.HTTPError as error:
            retry_after = error.headers.get("Retry-After", "")
            return error.code, retry_after, b""
        except urllib.error.URLError as error:
            return None, describe_error(error.reason), b""
        except (TimeoutError, socket.timeout):
            return None, "délai dépassé", b""
        except (ssl.SSLError, ConnectionError, OSError) as error:
            return None, describe_error(error), b""
        finally:
            time.sleep(HOST_DELAY)


def describe_error(reason: object) -> str:
    if isinstance(reason, socket.gaierror):
        return "domaine introuvable (DNS)"
    if isinstance(reason, (TimeoutError, socket.timeout)):
        return "délai dépassé"
    if isinstance(reason, ssl.SSLCertVerificationError):
        return f"certificat TLS invalide ({reason.verify_message})"
    if isinstance(reason, ssl.SSLError):
        return f"erreur TLS ({reason.reason})"
    if isinstance(reason, ConnectionRefusedError):
        return "connexion refusée"
    if isinstance(reason, ConnectionResetError):
        return "connexion interrompue par le serveur"
    return str(reason)


def fetch_with_retries(url: str) -> tuple[int | None, str, bytes]:
    status, message, body = fetch(url)
    for attempt in range(RETRIES):
        transient = status is None and "DNS" not in message
        if not (transient or status == 429 or (status or 0) >= 500):
            break
        wait = 2.0 * (attempt + 1)
        if status == 429 and message.isdigit():
            wait = min(float(message), 30.0)
        time.sleep(wait)
        status, message, body = fetch(url)
    return status, message, body


def classify(status: int | None, message: str) -> tuple[str, str]:
    if status is None:
        if "DNS" in message or "refusée" in message or "TLS" in message:
            return BROKEN, message
        return UNSURE, message
    if 200 <= status < 300:
        return OK, f"HTTP {status}"
    if status in (404, 410):
        return BROKEN, f"HTTP {status} (page introuvable)"
    if status in (401, 403):
        return UNSURE, f"HTTP {status} (accès refusé, possiblement aux robots)"
    if status == 429:
        return UNSURE, "HTTP 429 (trop de requêtes)"
    if status >= 500:
        return UNSURE, f"HTTP {status} (erreur du serveur)"
    return UNSURE, f"HTTP {status}"


def check_youtube(url: str) -> tuple[str, str]:
    oembed = "https://www.youtube.com/oembed?format=json&url=" + urllib.parse.quote(
        url, safe=""
    )
    status, message, body = fetch_with_retries(oembed)
    if status == 200:
        try:
            title = json.loads(body.decode("utf-8", errors="replace")).get("title", "")
        except json.JSONDecodeError:
            title = ""  # réponse tronquée : la vidéo existe quand même
        return OK, f"vidéo « {title} »" if title else "vidéo disponible"
    if status in (400, 404):
        return BROKEN, f"vidéo YouTube introuvable ou supprimée (oEmbed {status})"
    if status in (401, 403):
        return UNSURE, "vidéo YouTube privée ou dont l'intégration est désactivée"
    return classify(status, message)


def check(url: str) -> tuple[str, str]:
    if YOUTUBE_ID_RE.search(url):
        return check_youtube(url)
    return classify(*fetch_with_retries(url)[:2])


# --------------------------------------------------------------------------
# Rapport
# --------------------------------------------------------------------------


def location_link(path: str, line: int) -> str:
    server = os.environ.get("GITHUB_SERVER_URL")
    repo = os.environ.get("GITHUB_REPOSITORY")
    sha = os.environ.get("GITHUB_SHA")
    label = f"{path}:{line}"
    if server and repo and sha:
        return f"[{label}]({server}/{repo}/blob/{sha}/{path}#L{line})"
    return f"`{label}`"


def table(results: list[Result]) -> list[str]:
    lines = ["| Lien | Problème | Emplacement(s) |", "|---|---|---|"]
    for result in results:
        places = "<br>".join(location_link(p, n) for p, n in result.locations)
        detail = result.detail.replace("|", "\\|")
        lines.append(f"| <{result.url}> | {detail} | {places} |")
    return lines


def build_report(results: list[Result]) -> str:
    broken = [r for r in results if r.state == BROKEN]
    unsure = [r for r in results if r.state == UNSURE]
    valid = [r for r in results if r.state == OK]
    now = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC")

    lines = [
        "# Rapport de vérification des liens",
        "",
        f"Généré le {now}.",
        "",
        "| | Nombre |",
        "|---|---:|",
        f"| Liens vérifiés | {len(results)} |",
        f"| ✅ Valides | {len(valid)} |",
        f"| ❌ Brisés | {len(broken)} |",
        f"| ⚠️ À vérifier à la main | {len(unsure)} |",
        "",
        "## ❌ Liens brisés",
        "",
    ]
    lines += table(broken) if broken else ["Aucun lien brisé. 🎉"]
    lines += ["", "## ⚠️ Liens à vérifier à la main", ""]
    if unsure:
        lines += [
            "Le serveur n'a pas permis de conclure (robots refusés, trop de "
            "requêtes, serveur lent). Ces liens fonctionnent souvent dans un "
            "navigateur.",
            "",
            *table(unsure),
        ]
    else:
        lines += ["Aucun."]

    videos = [r for r in valid if r.detail.startswith("vidéo «")]
    if videos:
        lines += [
            "",
            "## 🎬 Vidéos YouTube valides",
            "",
            "Titre actuel de chaque vidéo, pour confirmer qu'il s'agit de la bonne.",
            "",
            "| Lien | Titre | Emplacement(s) |",
            "|---|---|---|",
        ]
        for result in videos:
            places = "<br>".join(location_link(p, n) for p, n in result.locations)
            title = result.detail[len("vidéo ") :].replace("|", "\\|")
            lines.append(f"| <{result.url}> | {title} | {places} |")

    return "\n".join(lines) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", type=Path, default=Path("."), help="racine du dépôt")
    parser.add_argument(
        "--output", type=Path, default=Path("rapport-liens.md"), help="rapport Markdown"
    )
    args = parser.parse_args()

    links = collect_links(args.root.resolve())
    print(f"{len(links)} liens distincts à vérifier…", flush=True)

    def run(url: str) -> Result:
        state, detail = check(url)
        print(f"[{state}] {url} — {detail}", flush=True)
        return Result(url, state, detail, links[url])

    with ThreadPoolExecutor(max_workers=MAX_WORKERS) as pool:
        results = list(pool.map(run, sorted(links)))

    args.output.write_text(build_report(results), encoding="utf-8")
    broken = sum(r.state == BROKEN for r in results)
    unsure = sum(r.state == UNSURE for r in results)
    print(f"\n{broken} brisé(s), {unsure} à vérifier, rapport : {args.output}")
    return 1 if broken else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.exit(main())
