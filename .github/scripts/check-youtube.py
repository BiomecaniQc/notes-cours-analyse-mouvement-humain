#!/usr/bin/env python3
"""Checks that the YouTube videos of a list of addresses are still available.

YouTube answers "200 OK" even for a deleted or private video, so a plain link
checker sees nothing. Instead, this script queries:
  1. the oEmbed API: 200 = public video, 404/400 = video does not exist;
     401 = ambiguous (private video, or embedding disabled by the owner);
  2. when ambiguous, the video page, whose `playabilityStatus` field tells
     whether it can be played.
If YouTube blocks the request (anti-bot), the video is reported as a warning
without failing the check.

Usage: check-youtube.py links.txt   (one address per line)
Exit code 1 if at least one video cannot be found.
The Markdown summary is appended to $GITHUB_STEP_SUMMARY and to
$YOUTUBE_REPORT when these variables are set.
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
    """Returns (state, detail), state being "ok", "broken" or "unknown"."""
    watch = f"https://www.youtube.com/watch?v={video_id}"
    status, _ = fetch(
        "https://www.youtube.com/oembed?format=json&url="
        + urllib.parse.quote(watch, safe="")
    )
    if status == 200:
        return "ok", ""
    if status in (400, 404):
        return "broken", "video does not exist or was deleted"

    status, page = fetch(watch)
    match = re.search(r'"playabilityStatus":(\{.*?\})\s*,\s*"', page)
    if status != 200 or not match:
        return "unknown", f"unexpected response from YouTube (HTTP {status})"
    playability = match.group(1)
    state = re.search(r'"status":"(\w+)"', playability)
    reason = re.search(r'"reason":"((?:[^"\\]|\\.)*)"', playability)
    state = state.group(1) if state else "?"
    reason = json.loads(f'"{reason.group(1)}"') if reason else ""
    if state == "OK":
        return "ok", ""
    if "bot" in reason.lower():
        return "unknown", f"YouTube anti-bot check ({reason})"
    if state == "LOGIN_REQUIRED" and "private" not in reason.lower():
        return "ok", f"sign-in required, e.g. age restriction ({reason})"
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

    summary = [f"## YouTube videos: {len(videos)} checked, {broken} not found"]
    if rows:
        summary += ["", "| | Address | Detail |", "|---|---|---|", *rows]
    for variable in ("GITHUB_STEP_SUMMARY", "YOUTUBE_REPORT"):
        if path := os.environ.get(variable):
            with open(path, "a", encoding="utf-8") as file:
                file.write("\n".join(summary) + "\n")
    print(summary[0])
    sys.exit(1 if broken else 0)


if __name__ == "__main__":
    main()
