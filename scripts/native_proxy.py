"""Generate the macOS ARM formula from one published wheel and pip's wheel-only report."""

import json
import platform
import re
import subprocess
import sys
import urllib.request
from pathlib import Path

TEMPLATE = Path(__file__).with_name("lightnow-proxy.rb.in")
FORMULA = TEMPLATE.parents[1] / "Formula/lightnow-proxy.rb"
CLI = FORMULA.with_name("lightnow-cli.rb")
SUFFIX = "-cp311-abi3-macosx_14_0_arm64.whl"


def check_artifact(url, digest):
    if not re.fullmatch(r"https://files\.pythonhosted\.org/packages/[a-zA-Z0-9_./%+-]+\.whl", url):
        raise ValueError(f"unexpected wheel URL: {url}")
    if not re.fullmatch(r"[a-f0-9]{64}", digest):
        raise ValueError("invalid wheel SHA-256")


def select_wheel(release, version):
    name = f"lightnow_proxy-{version}{SUFFIX}"
    matches = [
        item for item in release["urls"]
        if item["packagetype"] == "bdist_wheel" and not item["yanked"]
        and item["filename"] == name
    ]
    if len(matches) != 1 or not matches[0]["url"].endswith("/" + name):
        raise ValueError(f"expected exactly one non-yanked {name}")
    return matches[0]["url"], matches[0]["digests"]["sha256"]


def render(version, url, sha, report):
    resources = {}
    main = []
    for item in report["install"]:
        name = re.sub(r"[-_.]+", "-", item["metadata"]["name"]).lower()
        info = item["download_info"]
        source = info["url"]
        digest = info["archive_info"]["hashes"]["sha256"]
        if name == "lightnow-proxy":
            main.append((item["metadata"]["version"], source, digest))
            continue
        if not re.fullmatch(r"[a-z0-9][a-z0-9-]*", name) or name in resources:
            raise ValueError("invalid or duplicate Python resource")
        check_artifact(source, digest)
        resources[name] = (
            f'  resource "{name}" do\n'
            f'    url "{source}", using: :nounzip\n'
            f'    sha256 "{digest}"\n'
            '  end'
        )
    if main != [(version, url, sha)] or not resources:
        raise ValueError("pip resolution does not match the selected release")
    return (TEMPLATE.read_text().replace("@WHEEL@", url).replace("@VERSION@", version)
            .replace("@SHA256@", sha)
            .replace("@RESOURCES@", "\n\n".join(resources[k] for k in sorted(resources))))


def main(version, current, old_url, old_sha):
    if not re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version):
        raise ValueError("invalid version")
    with urllib.request.urlopen(f"https://pypi.org/pypi/lightnow-proxy/{version}/json", timeout=30) as response:
        url, digest = select_wheel(json.load(response), version)
    check_artifact(url, digest)
    if current == version:
        if (url, digest) != (old_url, old_sha):
            raise ValueError("existing formula differs from PyPI")
        return
    if (sys.platform, platform.machine(), sys.version_info[:2]) != ("darwin", "arm64", (3, 13)):
        raise ValueError("resolve on macOS ARM64 with Python 3.13")
    # Keep Homebrew's one-day cooldown for dependencies. Pin the verified main wheel directly.
    output = subprocess.check_output([
        sys.executable, "-m", "pip", "--isolated", "install", "-q", "--disable-pip-version-check",
        "--ignore-installed", "--dry-run", "--only-binary=:all:", "--platform=macosx_14_0_arm64",
        "--uploaded-prior-to=P1D", "--report=-", f"{url}#sha256={digest}",
    ])
    formula = render(version, url, digest, json.loads(output))
    # Only the native proxy shares its executable with the standalone CLI.
    cli = CLI.read_text()
    conflict = '  conflicts_with "lightnow-proxy", because: "both install the lightnow command"\n\n'
    if conflict not in cli:
        start = cli.index("  resource ")
        CLI.write_text(cli[:start] + conflict + cli[start:])
    FORMULA.write_text(formula)


if __name__ == "__main__":
    main(*sys.argv[1:])
