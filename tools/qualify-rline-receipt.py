"""Bind the staged RLINE browser release to its owning GRAPH revision."""

import hashlib
import io
import json
import subprocess
import sys
from pathlib import Path
from zipfile import ZipFile


def qualify(site, owner, tree, staged):
    path = site / "provenance.json"
    receipt = json.loads(path.read_text(encoding="utf-8"))
    if receipt.get("dirty") is not False or receipt.get("commit") != staged:
        raise ValueError("RLINE provenance does not name the clean staged commit")

    expected_zip = subprocess.check_output(
        ["git", "-c", "core.autocrlf=false", "archive", "--format=zip", tree]
    )
    with ZipFile(site / "source.zip") as published, ZipFile(io.BytesIO(expected_zip)) as expected:
        files = [info.filename for info in expected.infolist() if not info.is_dir()]
        published_files = [info.filename for info in published.infolist() if not info.is_dir()]
        if sorted(files) != sorted(published_files):
            raise ValueError("RLINE source ZIP members differ from the staged tree")
        for name in files:
            if published.read(name) != expected.read(name):
                raise ValueError(f"RLINE source ZIP member differs: {name}")
        if (site / "LICENSE").read_bytes() != expected.read("LICENSE"):
            raise ValueError("RLINE published license differs from the staged source")

    artifacts = ("source.zip", "pkg/rline_web_bg.wasm", "pkg/rline_web.js")
    receipt["owner_commit"] = owner
    receipt["tree"] = tree
    receipt["repository"] = f"https://github.com/giodl73-repo/GRAPH/tree/{owner}/projects/rline"
    receipt["sha256"] = {
        name: hashlib.sha256((site / name).read_bytes()).hexdigest() for name in artifacts
    }
    path.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    site, owner, tree, staged = sys.argv[1:]
    qualify(Path(site), owner, tree, staged)
