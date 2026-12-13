# Navigating and refreshing the code graph

Start with the [Graphify report](../graphify-out/GRAPH_REPORT.md) or open
[graph.html](../graphify-out/graph.html) locally in a browser. The visualization
loads vis-network from unpkg. The [JSON graph](../graphify-out/graph.json)
and report also work without that script. For a symbol lookup from the root run
`graphify explain "loadModsData" --graph graphify-out/graph.json`.

Use the graph to find code. Confirm behavior in the source and tests.
A missing edge does not prove a missing call. In particular, check Riverpod
registrations, callbacks and native macros directly. The initial scan reported
partial parsing of `linux/runner/my_application.h` and no symbols from
`windows/runner/resource.h` and `windows/runner/utils.h`.

## What is tracked

[The generator](../tool/graphify.py) copies selected source files into an
empty temporary directory and runs Graphify's local code extraction. Inputs
include Dart app and test files, desktop runner sources, packaging scripts and
tools. See `SOURCES` and `EXTENSIONS` there for exact scope. Review them when
adding a platform, language or top-level source directory.

Markdown, manifests, build trees, other checkouts and prior graph caches are
outside this scan. Documentation changes need editorial review separately.
The [snapshot](../graphify-out/snapshot.json) fingerprints paths, contents,
tool version and all three outputs. This works across commits that change
only prose. The check ignores CRLF versus LF. Avoid raw `graphify update .`
in the checkout because that can mix ignored local artifacts into the scan.
Keep caches, history, local paths and settings out of Git.

## Setup and automatic refresh

Reading the published files requires no installation. For rebuilding, use
Python 3.10+ for the scripts and the pinned Graphifyy CLI on PATH. With uv,
install the CLI in its own Python environment. Run from a trusted checkout.

```sh
uv tool install --python 3.12 graphifyy==0.9.129
graphify --version
python tool/install_graph_hook.py
```

Use `python3` where appropriate. Install the hook once per clone. Git does
not distribute active hooks through commits. The [installer](../tool/install_graph_hook.py)
uses the current interpreter path and refuses to replace an existing hook or
override a custom hooks directory. Review and integrate manually if needed.
If moving Python or changing the hook, review the installed copy in the Git
hooks directory before replacing it. The hook runs repository code, so review
changes to the generator before committing.

On a normal commit the hook checks the **staged** source snapshot, rebuilds
when stale and stages only the four generated files. Unstaged source edits
stay out. An edited generator or conflicting unstaged output can stop the
commit. Review those changes first. After resolving them, rerun the staged
check or rebuild from the intended index. Git clients that bypass hooks need
the manual steps below.

## Manual workflow

- Check the working tree with `python tool/graphify.py --check`. This includes
  new, non-ignored sources. Run `python tool/graphify.py` to refresh a cleanly
  scoped change. Inspect new files first so private experiments stay local.
- With concurrent work or partial staging, stage only intended sources, then
  run `python tool/graphify.py --staged`. Verify with
  `python tool/graphify.py --staged --check`. This compares the index inputs
  to the generated files on disk.
- Without the hook, stage the reviewed outputs explicitly with
  `git add -- graphify-out/GRAPH_REPORT.md graphify-out/graph.html graphify-out/graph.json graphify-out/snapshot.json`.
  Review the staged diff and check for local paths and unexpected omissions.
- Use `--force` only for a deliberate clean rebuild. When upgrading Graphifyy,
  update the generator pin and these instructions together. Compare coverage
  and warnings before accepting the regenerated output.
