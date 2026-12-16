#!/usr/bin/env python3
"""Checks every web address of the document, like the "Link check" GitHub
action.

Examples (from any folder):
    python scripts/main-check-links.py                     # all tracked configs
    python scripts/main-check-links.py configs/EPS230.toml # a single config
    python scripts/main-check-links.py --vscode            # the VS Code preview config

With --vscode, the configuration is read from .vscode/settings.json
(`"config=configs/<name>.toml"` in `tinymist.typstExtraArgs`), as for the
preview; without that line, configs/default.toml is used.

Web pages are checked by lychee if it is installed (https://lychee.cli.rs),
otherwise by a simplified check; YouTube videos are checked separately (see
scripts/misc/youtube.py). Requires Typst in the PATH; no Python dependency.
"""

import argparse
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from misc import ROOT, links, pages, youtube


def check_pages(urls: list[str]) -> bool:
    if shutil.which("lychee") is None:
        print("(lychee is not installed: simplified check)", flush=True)
        return pages.check(urls)
    with tempfile.NamedTemporaryFile("w", suffix=".txt", delete=False, encoding="utf-8") as file:
        file.write("\n".join(urls) + "\n")
    try:
        command = ["lychee", "--config", str(pages.LYCHEE_CONFIG), file.name]
        return subprocess.run(command, cwd=ROOT).returncode == 0
    finally:
        Path(file.name).unlink()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("configs", nargs="*", help="configurations (default: all tracked ones)")
    parser.add_argument("--vscode", action="store_true", help="use the configuration of the VS Code preview")
    parser.add_argument(
        "--links", type=Path, metavar="FILE", help="read the addresses from this file instead of extracting them"
    )
    parser.add_argument(
        "--only",
        choices=("extract", "pages", "youtube"),
        help="extract: print the addresses and stop; pages / youtube: run only this check",
    )
    args = parser.parse_args()

    if args.links:
        urls = [line.strip() for line in args.links.read_text(encoding="utf-8").splitlines() if line.strip()]
    else:
        if shutil.which("typst") is None:
            print("Typst not found in the PATH.", file=sys.stderr)
            return 2
        configs = args.configs or links.tracked_configs()
        if args.vscode:
            configs = [links.vscode_config()]
            print(f"VS Code preview configuration: {configs[0]}", file=sys.stderr)
        try:
            urls = links.extract(configs)
        except RuntimeError as error:
            print(f"Compilation failed: {error}", file=sys.stderr)
            return 1

    if args.only == "extract":
        print("\n".join(urls))
        return 0
    print(f"{len(urls)} unique addresses found")

    ok = True
    if args.only in (None, "pages"):
        print("\n== Web pages", flush=True)
        ok &= check_pages(urls)
    if args.only in (None, "youtube"):
        print("\n== YouTube videos", flush=True)
        ok &= youtube.check_videos(urls)
    return 0 if ok else 1


if __name__ == "__main__":
    for stream in (sys.stdout, sys.stderr):
        stream.reconfigure(encoding="utf-8", errors="replace")
    sys.exit(main())
