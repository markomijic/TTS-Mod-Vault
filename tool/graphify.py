"""Build the shareable Graphify snapshot from project sources, never local caches."""

import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "graphify-out"
VERSION = "0.9.129"
FILES = ("graph.json", "graph.html", "GRAPH_REPORT.md")
STAMP = "snapshot.json"
SOURCES = ("lib", "test", "integration_test", "linux/runner", "windows/runner",
           "macos/Runner", "macos/RunnerTests", "packaging", "bin", "tool")
EXTENSIONS = {".dart", ".h", ".hpp", ".c", ".cpp", ".cc", ".swift", ".m",
              ".mm", ".sh", ".ps1", ".py"}


def git(*args, data=None):
    return subprocess.check_output(["git", *args], cwd=ROOT, input=data)


def inputs(staged):
    options = [] if staged else ["--others", "--exclude-standard"]
    paths = git("ls-files", "-z", "--cached", *options, "--", *SOURCES)
    return sorted({p for p in paths.split(b"\0") if p and
                   Path(os.fsdecode(p)).suffix in EXTENSIONS and
                   (staged or (ROOT / os.fsdecode(p)).is_file())})


def digest(data):
    return hashlib.sha256(data.replace(b"\r\n", b"\n")).hexdigest()


def snapshot(source, paths):
    hashes = {}
    for raw in paths:
        name = os.fsdecode(raw)
        path = source / name
        if path.is_symlink() or not path.resolve().is_relative_to(source.resolve()):
            raise SystemExit(f"Check linked source before graphing: {name}")
        hashes[name] = digest(path.read_bytes())
    return {"graphifyy": VERSION, "files": len(paths),
            "inputs": digest(json.dumps(hashes, sort_keys=True).encode())}


def current(expected):
    try:
        meta = json.loads((OUT / STAMP).read_text(encoding="utf-8"))
        return meta == dict(expected, outputs={
            name: digest((OUT / name).read_bytes()) for name in FILES})
    except (OSError, ValueError):
        return False


def build(source, meta):
    env = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
    env.update(GRAPHIFY_NO_AUTO_REFRESH="1", GRAPHIFY_VIZ_NODE_LIMIT="20000",
               PYTHONUTF8="1", PYTHONHASHSEED="0")
    version = subprocess.check_output(["graphify", "--version"], env=env, cwd=source)
    if version.decode().strip() != "graphify " + VERSION:
        raise SystemExit(f"Install graphifyy {VERSION} as documented in docs/graphify.md")
    subprocess.run(["graphify", "update", "."], cwd=source, env=env, check=True)
    results = {}
    for name in FILES:
        text = (source / "graphify-out" / name).read_text(encoding="utf-8")
        if not text or any(s in text.replace("\\", "/").lower()
                           for s in ("/users/", "/home/", "vault-graph-", ":/users/")):
            raise SystemExit(f"Review empty output or machine-specific paths in {name}")
        results[name] = ("\n".join(line.rstrip() for line in text.split("\n")).rstrip()
                         + "\n").encode()
    graph = json.loads(results["graph.json"])
    if not graph.get("nodes") or not (graph.get("links") or graph.get("edges")):
        raise SystemExit("Empty Graphify graph")
    represented = {node.get("source_file") for node in graph["nodes"]}
    missing = {f.relative_to(source).as_posix() for f in source.rglob("*.dart")} - represented
    if missing:
        raise SystemExit(f"Review Dart files missing from Graphify: {sorted(missing)}")
    meta["outputs"] = {name: digest(data) for name, data in results.items()}
    results[STAMP] = (json.dumps(meta, indent=2) + "\n").encode()
    OUT.mkdir(exist_ok=True)
    for name, data in results.items():
        (OUT / name).write_bytes(data)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--staged", action="store_true", help="Use Git index contents")
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()
    paths = inputs(args.staged)
    with tempfile.TemporaryDirectory(prefix="vault-graph-") as tmp:
        source = Path(tmp) / "TTS-Mod-Vault"
        source.mkdir()
        if args.staged:
            git("checkout-index", "-z", "--stdin", "--prefix=" + source.as_posix() + "/",
                data=b"\0".join(paths) + b"\0")
        meta = snapshot(source if args.staged else ROOT, paths)
        if not args.force and current(meta):
            print(f"Graphify snapshot current ({len(paths)} sources).")
            return
        if args.check:
            raise SystemExit("Graphify snapshot stale. See docs/graphify.md")
        if not args.staged:
            for raw in paths:
                name = os.fsdecode(raw)
                dest = source / name
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes((ROOT / name).read_bytes())
            if snapshot(source, paths) != meta:
                raise SystemExit("Sources changed during copy. Retry.")
        build(source, meta)


if __name__ == "__main__":
    main()
