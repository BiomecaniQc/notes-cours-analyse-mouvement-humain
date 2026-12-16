"""Simplified check of web pages, used when lychee is not installed.

The settings (accepted codes, excluded addresses, timeout, concurrency,
retries) are read from .github/lychee.toml, shared with lychee.
"""

import re
import time
import tomllib
import urllib.error
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor

from . import ROOT

LYCHEE_CONFIG = ROOT / ".github" / "lychee.toml"
HEADERS = {
    "User-Agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 "
    "(KHTML, like Gecko) Chrome/120.0 Safari/537.36",
}


def _accepted(rules: list[str]):
    """Turns lychee's `accept` ("200..=299", "429", ...) into a predicate."""
    ranges = []
    for rule in rules:
        low, _, high = str(rule).partition("..")
        high = high.lstrip("=") or low
        ranges.append((int(low), int(high)))
    return lambda code: any(low <= code <= high for low, high in ranges)


def _status(url: str, timeout: float, retries: int) -> str:
    """HTTP status code of the address, or a short error description."""
    # Non-ASCII characters (e.g. "Trainée") must be percent-encoded.
    url = urllib.parse.quote(url, safe=":/?#[]@!$&'()*+,;=%~")
    request = urllib.request.Request(url, headers=HEADERS)
    for attempt in range(retries + 1):
        try:
            with urllib.request.urlopen(request, timeout=timeout) as response:
                return str(response.status)
        except urllib.error.HTTPError as error:
            result = str(error.code)
            if error.code < 500 and error.code != 429:
                return result
        except Exception as error:  # timeout, DNS, TLS, ...
            result = f"unreachable ({getattr(error, 'reason', error)})"
        if attempt < retries:
            time.sleep(1 + attempt)
    return result


def check(urls: list[str]) -> bool:
    """Prints the broken addresses. Returns True if every page responds."""
    with open(LYCHEE_CONFIG, "rb") as file:
        config = tomllib.load(file)
    accepted = _accepted(config.get("accept", ["200..=299"]))
    excluded = [re.compile(pattern) for pattern in config.get("exclude", [])]
    timeout = config.get("timeout", 30)
    retries = config.get("max_retries", 0)

    urls = [url for url in urls if not any(p.search(url) for p in excluded)]
    with ThreadPoolExecutor(max_workers=config.get("max_concurrency", 8)) as pool:
        statuses = list(pool.map(lambda url: _status(url, timeout, retries), urls))

    broken = [
        f"{status} {url}" for url, status in zip(urls, statuses) if not (status.isdigit() and accepted(int(status)))
    ]
    print("\n".join(broken) if broken else f"All {len(urls)} pages respond.")
    return not broken
