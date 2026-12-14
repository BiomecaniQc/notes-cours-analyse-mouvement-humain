#!/usr/bin/env python3
"""Exporte chaque figure du document dans un fichier séparé.

Chaque fichier `chapters/<chapitre>/media/<figure>.typ` est compilé seul, sur
une page ajustée au dessin, vers `figures/<chapitre>/<figure>.<format>`.
Les photos (jpg, png, ...) des dossiers `media/` sont copiées telles quelles.

Exemples :
    python scripts/export-figures.py                       # tout, en PNG
    python scripts/export-figures.py --format svg
    python scripts/export-figures.py --format pdf --chapter frottements
    python scripts/export-figures.py --transparent --ppi 600
    python scripts/export-figures.py --config configs/EPS230.toml

Nécessite Typst (https://typst.app) dans le PATH; aucune dépendance Python.
"""

from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
RASTER_EXTENSIONS = {".jpg", ".jpeg", ".png", ".gif", ".webp", ".svg"}

# Document enveloppe : page ajustée au dessin, même langue que le livre.
WRAPPER = """\
#set page(width: auto, height: auto, margin: {margin}pt, fill: {fill})
#set text(lang: "fr")
#include "/{source}"
"""


def export(source: Path, target: Path, args: argparse.Namespace) -> tuple[Path, str]:
    """Compile une figure. Retourne (source, message d'erreur ou "")."""
    target.parent.mkdir(parents=True, exist_ok=True)
    wrapper = WRAPPER.format(
        margin=args.margin,
        fill="none" if args.transparent else "white",
        source=source.relative_to(ROOT).as_posix(),
    )
    command = [
        args.typst, "compile", "-", str(target),
        "--root", str(ROOT),
        "--format", args.format,
        "--input", f"config={args.config}",
    ]  # fmt: skip
    if args.format == "png":
        command += ["--ppi", str(args.ppi)]
    result = subprocess.run(
        command, input=wrapper, capture_output=True, text=True, encoding="utf-8"
    )
    return source, "" if result.returncode == 0 else result.stderr.strip()


def main() -> int:
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    parser.add_argument(
        "--format", choices=("png", "svg", "pdf"), default="png", help="format de sortie (défaut : png)"
    )
    parser.add_argument("--output", type=Path, default=ROOT / "figures", help="dossier de sortie (défaut : figures/)")
    parser.add_argument(
        "--chapter", action="append", metavar="NOM", help="limiter à ce chapitre (option répétable)"
    )
    parser.add_argument("--ppi", type=int, default=300, help="résolution des PNG (défaut : 300)")
    parser.add_argument("--margin", type=float, default=5, help="marge autour du dessin, en points (défaut : 5)")
    parser.add_argument("--transparent", action="store_true", help="fond transparent plutôt que blanc")
    parser.add_argument(
        "--config", default="configs/default.toml", help="configuration (terminologie, mannequin 3D, ...)"
    )
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 4, help="compilations en parallèle")
    parser.add_argument("--typst", default="typst", help="exécutable Typst")
    args = parser.parse_args()

    if shutil.which(args.typst) is None:
        print(f"Typst introuvable (« {args.typst} »). Voir le README pour l'installer.", file=sys.stderr)
        return 2
    if not (ROOT / args.config).is_file():
        print(f"Configuration introuvable : {args.config}", file=sys.stderr)
        return 2

    chapters = sorted(p for p in (ROOT / "chapters").iterdir() if (p / "media").is_dir())
    if args.chapter:
        unknown = set(args.chapter) - {p.name for p in chapters}
        if unknown:
            print(f"Chapitre(s) sans dossier media/ : {', '.join(sorted(unknown))}", file=sys.stderr)
            return 2
        chapters = [p for p in chapters if p.name in args.chapter]

    drawings: list[tuple[Path, Path]] = []
    copied = 0
    for chapter in chapters:
        target_dir = args.output / chapter.name
        sources = sorted((chapter / "media").iterdir())
        drawings += [(s, target_dir / f"{s.stem}.{args.format}") for s in sources if s.suffix == ".typ"]
        compiled = {target.name for _, target in drawings if target.parent == target_dir}
        for source in sources:
            if source.suffix.lower() in RASTER_EXTENSIONS:
                # Une photo du même nom qu'une figure compilée ne doit pas l'écraser.
                name = source.name
                if name in compiled:
                    name = f"{source.stem}-original{source.suffix}"
                target_dir.mkdir(parents=True, exist_ok=True)
                shutil.copy2(source, target_dir / name)
                copied += 1

    print(f"{len(drawings)} figures à compiler en {args.format}, {copied} image(s) copiée(s)…", flush=True)
    start = time.monotonic()
    failures: list[tuple[Path, str]] = []
    with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
        jobs = [pool.submit(export, source, target, args) for source, target in drawings]
        for done, job in enumerate(jobs, start=1):
            source, error = job.result()
            name = source.relative_to(ROOT).as_posix()
            print(f"[{done}/{len(jobs)}] {'ÉCHEC' if error else 'ok   '} {name}", flush=True)
            if error:
                failures.append((source, error))

    print(f"\nTerminé en {time.monotonic() - start:.0f} s : {args.output}")
    for source, error in failures:
        print(f"\n--- {source.relative_to(ROOT).as_posix()} ---\n{error}", file=sys.stderr)
    if failures:
        print(f"\n{len(failures)} figure(s) en échec.", file=sys.stderr)
    return 1 if failures else 0


if __name__ == "__main__":
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8", errors="replace")
    sys.exit(main())
