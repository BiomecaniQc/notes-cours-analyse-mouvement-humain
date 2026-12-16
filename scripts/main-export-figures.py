#!/usr/bin/env python3
"""Exports every figure of the document to a separate file.

The figures are taken from the compiled document, as the reader sees them:
the document is compiled in "figure export" mode (see common/figure-export.typ),
which lays out each figure again on a page of its own, fitted to it, with the
width it has in the text. Files of the `media/` folders that are not figures
(shared data, parts of a figure) are therefore not exported, and what the text
does to a figure (size, parameters, added elements) is kept.

Each figure is written to `figures/<chapter>/<kind>-<number>-<label>.<format>`,
e.g. `figures/frottements/figure-03-coulomb-friction.png`. The files of the
chosen format already in these chapter folders are deleted first.

Examples:
    python scripts/main-export-figures.py                       # images and tables, as PNG
    python scripts/main-export-figures.py --format svg
    python scripts/main-export-figures.py --format pdf --chapter frottements
    python scripts/main-export-figures.py --transparent --ppi 600
    python scripts/main-export-figures.py --kind image --kind video
    python scripts/main-export-figures.py --config configs/EPS230.toml

The document is compiled twice: quickly to list the figures (without rendering
the mannequins, see common/mannequin/mannequin.typ), then fully to export them.

Requires Typst (https://typst.app) in the PATH; no Python dependency.
"""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from misc import ROOT

KINDS = {"image": "figure", "table": "table", "video": "video", "raw": "code"}
QUERY = "query(<figure-export>).map(it => (page: it.location().page(), ..it.value))"

# Converts an exported SVG to a PDF, keeping the vector drawing.
PDF_WRAPPER = """\
#set page(width: auto, height: auto, margin: 0pt, fill: none)
#image("/{svg}")
"""


def typst(
    args: argparse.Namespace, *command: str, stdin: str | None = None, root: Path = ROOT, inputs: tuple[str, ...] = ()
) -> str:
    """Runs Typst on the document in export mode. Returns its output, or raises
    RuntimeError with its error message."""
    inputs = [
        *inputs,
        "--input", f"config={args.config}",
        "--input", "figure-export=true",
        "--input", f"figure-export-margin={args.margin}",
        "--input", f"figure-export-transparent={str(args.transparent).lower()}",
    ]  # fmt: skip
    result = subprocess.run(
        [args.typst, *command, "--root", str(root), *inputs],
        cwd=ROOT, input=stdin, capture_output=True, text=True, encoding="utf-8",
    )  # fmt: skip
    if result.returncode != 0:
        raise RuntimeError(result.stderr.strip())
    return result.stdout


def file_name(figure: dict) -> str:
    """`<kind>-<number>-<label>`, the label without its prefix (`fig:`, ...)."""
    name = f"{KINDS.get(figure['kind'], figure['kind'])}-{figure['number']:02d}"
    if figure["label"]:
        name += "-" + re.sub(r"[^\w.-]+", "-", figure["label"].split(":", 1)[-1])
    return name


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--format", choices=("png", "svg", "pdf"), default="png", help="output format (default: png)")
    parser.add_argument("--output", type=Path, default=ROOT / "figures", help="output folder (default: figures/)")
    parser.add_argument("--chapter", action="append", metavar="NAME", help="only this chapter (repeatable)")
    parser.add_argument(
        "--kind",
        action="append",
        choices=sorted(KINDS),
        help="only this kind of figure (repeatable; default: image and table)",
    )
    parser.add_argument("--ppi", type=int, default=300, help="resolution of the PNGs (default: 300)")
    parser.add_argument("--margin", type=float, default=5, help="margin around the figure, in points (default: 5)")
    parser.add_argument("--transparent", action="store_true", help="transparent background instead of white")
    parser.add_argument(
        "--config", default="configs/default.toml", help="configuration (chapters, terminology, 3D mannequin, ...)"
    )
    parser.add_argument("--jobs", type=int, default=os.cpu_count() or 4, help="parallel conversions (PDF only)")
    parser.add_argument("--typst", default="typst", help="Typst executable")
    args = parser.parse_args()
    kinds = args.kind or ["image", "table"]
    output = args.output.resolve()

    if shutil.which(args.typst) is None:
        print(f'Typst not found ("{args.typst}"). See the README to install it.', file=sys.stderr)
        return 2
    if not (ROOT / args.config).is_file():
        print(f"Configuration not found: {args.config}", file=sys.stderr)
        return 2

    start = time.monotonic()
    print("Listing the figures of the document…", flush=True)
    try:
        # The page numbers do not depend on the rendering of the mannequins (see
        # common/figure-export.typ): the fastest one is enough to list them.
        command = ["eval", "--in", "main.typ", "--format", "json", QUERY]
        figures = json.loads(typst(args, *command, inputs=("--input", "mannequin-render=none")))
    except RuntimeError as error:
        print(f"Compilation failed:\n{error}", file=sys.stderr)
        return 1

    if args.chapter:
        unknown = set(args.chapter) - {figure["chapter"] for figure in figures}
        if unknown:
            print(f"Chapter(s) without figures in {args.config}: {', '.join(sorted(unknown))}", file=sys.stderr)
            return 2
        figures = [figure for figure in figures if figure["chapter"] in args.chapter]
    figures = [figure for figure in figures if figure["kind"] in kinds]
    if not figures:
        print("No figure to export.")
        return 0

    for chapter in {figure["chapter"] for figure in figures}:
        for old in (output / chapter).glob(f"*.{args.format}"):
            old.unlink()

    # Typst writes PNG and SVG one file per page, but PDF as a single file: for
    # PDF, the pages are exported as SVG, then each one is converted to PDF.
    page_format = "svg" if args.format == "pdf" else args.format
    print(f"Exporting {len(figures)} figures to {args.format}…", flush=True)
    output.mkdir(parents=True, exist_ok=True)
    # Inside the output folder: Typst installed as a snap cannot write to /tmp.
    with tempfile.TemporaryDirectory(dir=output, prefix=".export-") as pages_dir:
        pages_dir = Path(pages_dir)
        command = ["compile", "main.typ", str(pages_dir / f"{{p}}.{page_format}"), "--format", page_format]
        command += ["--pages", ",".join(str(figure["page"]) for figure in figures)]
        if page_format == "png":
            command += ["--ppi", str(args.ppi)]
        try:
            typst(args, *command)
        except RuntimeError as error:
            print(f"Compilation failed:\n{error}", file=sys.stderr)
            return 1

        def save(figure: dict) -> str:
            """Moves (or converts) the page of the figure. Returns an error message or ""."""
            page = pages_dir / f"{figure['page']}.{page_format}"
            target = output / figure["chapter"] / f"{file_name(figure)}.{args.format}"
            target.parent.mkdir(parents=True, exist_ok=True)
            if args.format != "pdf":
                shutil.move(page, target)
                return ""
            try:
                typst(args, "compile", "-", str(target), stdin=PDF_WRAPPER.format(svg=page.name), root=pages_dir)
            except RuntimeError as error:
                return str(error)
            return ""

        with ThreadPoolExecutor(max_workers=max(1, args.jobs)) as pool:
            errors = list(pool.map(save, figures))

    failures = 0
    for figure, error in zip(figures, errors):
        name = f"{figure['chapter']}/{file_name(figure)}.{args.format}"
        print(f"{'FAILED' if error else 'ok    '} {name}")
        if error:
            print(error, file=sys.stderr)
            failures += 1

    print(f"\nDone in {time.monotonic() - start:.0f} s: {output}")
    if failures:
        print(f"{failures} figure(s) failed.", file=sys.stderr)
    return 1 if failures else 0


if __name__ == "__main__":
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8", errors="replace")
    sys.exit(main())
