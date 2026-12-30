#!/usr/bin/env python3
"""Point Formula/chatvault-mcp.rb at the latest stable chatvault-mcp release.

  sync_chatvault.py check            Update the formula if a newer release exists.
  sync_chatvault.py apply VER SHA256 Write an already checked version into the formula.

`check` prints `version` and `sha256` lines for $GITHUB_OUTPUT, or nothing when current.
"""
import hashlib
import json
import os
import re
import sys
import urllib.request
from pathlib import Path

REPO = "Popcornnnnnnnn/chatvault-mcp"
FORMULA = Path("Formula/chatvault-mcp.rb")
VERSION = r"\d+\.\d+\.\d+"
SHA256 = r"[0-9a-f]{64}"
URL_PREFIX = f"https://github.com/{REPO}/releases/download/"
URL_LINE = re.compile(
    rf'^  url "{re.escape(URL_PREFIX)}v({VERSION})/popcornnn_chatvault_mcp-\1\.tar\.gz"$', re.M
)
SHA_LINE = re.compile(rf'^  sha256 "{SHA256}"$', re.M)
BOTTLE = re.compile(r"^  bottle do\n.*?^  end\n\n?", re.M | re.S)


def fail(message):
    sys.exit(f"error: {message}")


def asset_name(version):
    return f"popcornnn_chatvault_mcp-{version}.tar.gz"


def current_version(text):
    urls = URL_LINE.findall(text)
    if len(urls) != 1 or len(SHA_LINE.findall(text)) != 1:
        fail(f"{FORMULA} must contain exactly one expected url and sha256 line")
    return urls[0]


def apply(text, version, sha256):
    if not re.fullmatch(VERSION, version) or not re.fullmatch(SHA256, sha256):
        fail("invalid version or checksum")
    current_version(text)
    url = f"{URL_PREFIX}v{version}/{asset_name(version)}"
    text = URL_LINE.sub(f'  url "{url}"', text)
    text = SHA_LINE.sub(f'  sha256 "{sha256}"', text)
    # Bottles belong to the previous version.
    return BOTTLE.sub("", text)


def fetch(url, api=False):
    headers = {"User-Agent": "homebrew-tap-sync"}
    token = os.environ.get("GH_TOKEN")
    if api and token:
        headers["Authorization"] = f"Bearer {token}"
    request = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(request, timeout=60) as response:
        return response.read()


def parse(version):
    return tuple(int(part) for part in version.split("."))


def check(text):
    installed = current_version(text)
    release = json.loads(fetch(f"https://api.github.com/repos/{REPO}/releases/latest", api=True))
    tag = release.get("tag_name", "")
    if release.get("draft") or release.get("prerelease") or not re.fullmatch(f"v{VERSION}", tag):
        fail(f"unexpected latest release {tag!r}")
    version = tag[1:]
    if parse(version) <= parse(installed):
        print(f"chatvault-mcp {installed} is current", file=sys.stderr)
        return None

    name = asset_name(version)
    assets = {a["name"]: a for a in release.get("assets", []) if a.get("state") == "uploaded"}
    for required in (name, "SHA256SUMS.txt"):
        if required not in assets:
            fail(f"{tag} has no uploaded {required}")

    base = f"{URL_PREFIX}{tag}/"
    sums = fetch(base + "SHA256SUMS.txt").decode()
    listed = re.findall(rf"^({SHA256}) [ *]{re.escape(name)}$", sums, re.M)
    if len(listed) != 1:
        fail(f"SHA256SUMS.txt must list {name} once")
    sha256 = listed[0]
    if hashlib.sha256(fetch(base + name)).hexdigest() != sha256:
        fail(f"{name} does not match SHA256SUMS.txt")
    digest = assets[name].get("digest")
    if digest and digest != f"sha256:{sha256}":
        fail(f"{name} does not match the GitHub asset digest")
    return version, sha256


def main(argv):
    text = FORMULA.read_text()
    if argv == ["check"]:
        found = check(text)
        if found:
            FORMULA.write_text(apply(text, *found))
            print(f"version={found[0]}\nsha256={found[1]}")
    elif len(argv) == 3 and argv[0] == "apply":
        FORMULA.write_text(apply(text, argv[1], argv[2]))
    else:
        fail(__doc__)


if __name__ == "__main__":
    main(sys.argv[1:])
