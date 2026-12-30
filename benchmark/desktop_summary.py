"""Check and summarize the desktop harness JSONL. Times in ms, memory in MiB."""
import json
import sys
from itertools import chain, product
from math import ceil
from statistics import median


def stats(values):
    ordered = sorted(values)
    return "/".join(f"{n / 1000:.3f}" for n in
                    (median(ordered), ordered[ceil(.95 * len(ordered)) - 1]))


def summarize(rows):
    first = next(rows)
    rows = chain([first], rows)
    costs = len(first["scenario"]) == 4
    if costs:
        scenarios = [("4220", view, "covers", variant)
                     for variant in ("base", "noCheck", "noBlur")
                     for view in ("grid", "backups")]
    else:
        scenarios = product(("4220", "50000"), ("grid", "list"), ("blank", "covers"))
    for scenario in scenarios:
        size, view, mode = scenario[:3]
        header = next(rows)
        if header["scenario"] != list(scenario):
            raise ValueError(header)
        display = ("width", "height", "scale", "hz")
        if costs and any(header[k] != first[k] for k in display):
            raise ValueError("Display changed during grid comparison")
        print(*scenario, *(header[k] for k in display))
        memory = []

        def snapshot(phase):
            row = next(rows)
            if row["phase"] != phase:
                raise ValueError(row)
            if phase in ("ready", "scroll0", "scroll1") and bool(row["images"]) != (mode == "covers"):
                raise ValueError(row)
            memory.append(row)

        for phase in ("empty", "loaded", "ready"):
            snapshot(phase)
        edits = [next(rows) for _ in range(24)]
        for query in ("Azure", ""):
            samples = [e for e in edits if e["query"] == query]
            if [e["trial"] for e in samples] != list(range(12)):
                raise ValueError(samples)
            # Every eighth region is Azure. Mixed titles may become Realm Classic.
            count = 547 if size == "4220" else 5795
            for e in samples:
                if e["count"] != (count if query else int(size)) or not 0 < e["publish"] <= e["rasterEnd"]:
                    raise ValueError(e)
            print(query or "erase", *(stats(e[k] for e in samples) for k in ("publish", "rasterEnd")))
        snapshot("searched")
        pooled = []
        for direction in (0, 1):
            row = next(rows)
            frames = row["frames"]
            if row["pass"] != direction or len(frames) < 10:
                raise ValueError(direction)
            pooled.extend(frames)
            print("scroll", direction, len(frames), *(stats(f[i] for f in frames) for i in range(3)),
                  sum(max(f[:2]) > 1e6 / 60 for f in frames),
                  sum(max(f[:2]) > 1e6 / header["hz"] for f in frames))
            snapshot(f"scroll{direction}")
        if costs:
            print("pooled", len(pooled), *(stats(f[i] for f in pooled) for i in range(3)),
                  sum(max(f[:2]) > 1e6 / header["hz"] for f in pooled))
        snapshot("disposed")
        for k in ("heap", "rss", "images", "peak"):
            print(k, *(round(m[k] / 2**20, 2) for m in memory))
    if next(rows, None) is not None:
        raise ValueError("Unexpected trailing samples")


if __name__ == "__main__":
    with open(sys.argv[1], encoding="utf-8") as stream:
        summarize(map(json.loads, stream))
