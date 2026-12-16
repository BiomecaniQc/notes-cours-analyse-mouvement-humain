"""Lists (without duplicates) every web address of the compiled document.

Rather than searching the sources for "http", the compiled document is
queried (`typst eval` on `query(link)`): this gives exactly the links the
reader will see, including those built by functions (videos, shared
variables) or inserted from a configuration, and none of those that are
commented out.
"""

import json
import re
import subprocess
import sys

from . import ROOT

QUERY = 'query(link).map(it => it.dest).filter(d => type(d) == str and d.starts-with(regex("https?://")))'


def tracked_configs() -> list[str]:
    """Every configuration of configs/, except the *.local.toml ones."""
    return sorted(
        path.relative_to(ROOT).as_posix()
        for path in (ROOT / "configs").glob("*.toml")
        if not path.name.endswith(".local.toml")
    )


def vscode_config() -> str:
    """The configuration of the VS Code preview (`"config=configs/<name>.toml"`
    in `tinymist.typstExtraArgs` of .vscode/settings.json), or
    configs/default.toml. The file is JSON with comments: read with a regex."""
    try:
        text = (ROOT / ".vscode" / "settings.json").read_text(encoding="utf-8")
    except OSError:
        text = ""
    match = re.search(r'"config=([^"]+)"', text)
    return match.group(1) if match else "configs/default.toml"


def extract(configs: list[str]) -> list[str]:
    """Sorted unique web addresses of the document compiled with each config.
    Raises RuntimeError if a compilation fails."""
    links: set[str] = set()
    for config in configs:
        print(f"Extracting links: {config}", file=sys.stderr, flush=True)
        # The mannequin rendering has no effect on the links: "none" makes the
        # compilation much faster.
        result = subprocess.run(
            [
                "typst", "eval", "--in", "main.typ", "--format", "json",
                "--input", f"config={config}", "--input", "mannequin-render=none",
                QUERY,
            ],
            cwd=ROOT, capture_output=True, text=True, encoding="utf-8",
        )  # fmt: skip
        if result.returncode != 0:
            raise RuntimeError(f"{config}:\n{result.stderr.strip()}")
        links.update(json.loads(result.stdout))
    return sorted(links)
