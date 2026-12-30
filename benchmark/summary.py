"""Summarize Windows samples. Pass the JSONL file and logical processor count."""
import argparse
import json
from pathlib import Path
from statistics import median

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("data", type=Path)
parser.add_argument("threads", type=int)
args = parser.parse_args()
rows = list(map(json.loads, args.data.read_text().splitlines()))
assert len(rows) == 60
print("| Entries and cache | Range ms | Total ms | Scan | Headers + lookup | Prep | Workers | Tail | CPU ms | CPU % | End MiB | Read MiB | Write MiB | Reads |")
print("|---|" + "---:|" * 13)
for n in [100, 1000, 5000, 10000]:
    for mode in ["cold", "warm", "one"]:
        data = []
        trials = set()
        for size, t, m, total, start, end, peak, b, refs, marks, u, io in rows:
            if size != n or mode != m:
                continue
            trials.add(t)
            # Newer runs read all definitions in every mode.
            assert u in ({"cold": n, "warm": 0, "one": 1}[mode], n)
            # Runs before 25 December 2026 have the first set. Newer ones have no
            # separate preparation.
            a, h, d, w = [marks[k] for k in (
                ("getting initial", "creating adaptive", "Starting ", "All isolates")
                if "creating adaptive" in marks
                else ("scanned", "looked up", "looked up", "read"))]
            assert 0 <= a <= h <= d <= w <= total
            data.append([
                total/1000, a/1000, (h-a)/1000, (d-h)/1000, (w-d)/1000,
                (total-w)/1000, io[0]/10000, io[0]*10/total/args.threads,
                end/2**20, io[3]/2**20, io[4]/2**20, io[1]])
        assert trials == set(range(5))
        lo, hi = min(x[0] for x in data), max(x[0] for x in data)
        values = " | ".join(str(round(median(col), 2)) for col in zip(*data))
        print(f"| {n} {mode} | {lo:.1f} to {hi:.1f} | {values} |")
print(f"\nMaximum recorded process high-water mark {max(r[6] for r in rows)/2**20:.1f} MiB.")
