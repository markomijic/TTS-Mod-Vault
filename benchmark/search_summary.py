"""Validate the full search matrix and report median and nearest-rank p95."""
import json
import statistics
import sys
from pathlib import Path

cases = "broad region rare absent clear created broadCreated modified missingSort missing combined folder backup".split()
panels = {
    "ascii": [1000, 4220, 10000, 50000],
    "mixed": [1000, 10000, 50000],
    "repeated": [4220],
}
samples = {
    (corpus, n, case): {}
    for corpus, sizes in panels.items()
    for n in sizes
    for case in cases
}
counts = {}
for line in Path(sys.argv[1]).read_text(encoding="utf-8-sig").splitlines():
    corpus, n, trial, case, count, us = json.loads(line)
    key = corpus, n, case
    group = samples[key]
    if trial not in range(20) or trial in group or us <= 0 or not 0 <= count <= n:
        raise ValueError(line)
    if counts.setdefault(key, count) != count:
        raise ValueError(f"Inconsistent result count for {key}")
    group[trial] = us

for corpus, sizes in panels.items():
    print(f"\n### {corpus.title()}\n")
    print("| Case | " + " | ".join(map(str, sizes)) + f" | Matches at {sizes[-1]} |")
    print("|---|" + "---:|" * (len(sizes) + 1))
    for case in cases:
        row = [case]
        for n in sizes:
            data = sorted(samples[corpus, n, case].values())
            if len(data) != 20:
                raise ValueError(f"Incomplete trials for {corpus} {n} {case}")
            row.append(f"{statistics.median(data)/1000:.3f} / {data[18]/1000:.3f}")
        print("| " + " | ".join(row) + f" | {counts[corpus, sizes[-1], case]} |")
