# Library search and filtering · 18 December 2026

## Findings

**Profile alphabetical sorting first.** At 10,000 entries the same all-match
query took 12.69 ms with alphabetical order and 2.81 ms with creation-date
order for ASCII titles. Mixed titles took 37.56 and 3.80 ms respectively.
Clearing the query, which bypasses substring checks, still took 12.66 and
36.39 ms alphabetically. The missing-assets filter also kept enough entries
to take 24.73 ms with mixed titles. A 60 Hz frame interval is 16.67 ms.
These synchronous costs can consume an entire interval before layout.
This benchmark does not count dropped frames.

At 50,000 entries broad alphabetical searches took 78.0 ms for ASCII and
232.8 ms for mixed titles. A no-match scan took 6.8 and 11.3 ms respectively.
Combining filters cut the list to 1,667 entries and took under 4 ms at
the median in both panels. Result size matters as well as input size.

The smaller duplicate-heavy case took 3.32 ms for a broad alphabetical
search versus 4.92 ms with more varied ASCII titles. At that size the
configured debounce accounts for much more of the typing delay than the
measured computation. Changing it would also change how often searches run.

The current comparator lowercases both titles on each comparison. Test
computing a lowercase key once per entry and normalizing the query once
per update. Preserve the existing comparator and input order for equal
titles. Check rename, refresh, tab switches and retained memory before
considering a reusable sorted list. The measurements isolate sort choice
and title mix, not the exact cost of string conversion.

## Measurement boundary

Windows 11 Pro, Ryzen 7 5700X3D, 32 GiB RAM. Release build of d653096 with the existing local dependency and
localization edits, Flutter 3.50.3 and Dart 3.14.3. See the [reproduction
steps](../benchmark/README.md#search-and-filtering) and [raw samples](../benchmark/search.jsonl).

The [harness](../benchmark/search.dart) overrides only the library source.
Each stopwatch covers the state change and synchronous read of the production
[filtered list](../lib/src/library/library_providers.dart). Combined filters
include two state writes followed by one read. No widget listens during the
run. The [search field](../lib/src/library/ui/search.dart) adds a separate
500 ms debounce to typing. File loading, layout, rasterization, selection,
backups tab search and end-to-end input latency are outside this measurement.

One release process runs sizes in ascending order, ASCII first at each size.
Each panel uses the same fixed scenario order, two warm-up cycles and 20
measured cycles. Every result is checked for exact membership and order
outside the timer, accepting ties in either order. Validation, resets and
logging can influence subsequent garbage collection. Treat p95 as descriptive
of these runs. Compare future changes across multiple launches.

## Workloads

All inputs are generated in memory and shuffled with seed 42. The ASCII
and mixed panels use the same names except for É versus E and an em dash
versus a hyphen. Every fifth entry has a longer suffix. Of the remainder,
every eleventh ID shares a common title. The repeated panel cycles through
54 ASCII titles at 4,220 entries to model a duplicate-heavy library.
Its distribution is nearly uniform. The ASCII control at that size uses
more distinct titles. No personal file paths or titles enter the fixtures.

- **broad** searches for ReALm and matches all entries. **region** uses a
  case-mixed regional prefix. **rare** matches the digits 00001, giving two
  hits except in the repeated panel where the same IDs recur 158 times in
  total. **absent** has no hits. **clear** removes that query.
- **created**, **modified** and **missingSort** change sort order on the
  full list. **broadCreated** repeats the broad query under creation-date
  sorting. Other queries and filters use alphabetical order.
- **missing** keeps entries with missing assets. **combined** adds one
  folder and the no-backup status. **folder** and **backup** apply those
  filters independently. Ten folders, four backup states and three missing
  counts cycle by ID, so subsets are correlated. Fixtures have counts only,
  excluding invalid URL exceptions and asset-list traversal.

## Results

Each cell gives median / nearest-rank p95 in milliseconds. The last column
counts matches at the largest size in that panel.

### Ascii

| Case | 1000 | 4220 | 10000 | 50000 | Matches at 50000 |
|---|---:|---:|---:|---:|---:|
| broad | 1.050 / 1.198 | 4.921 / 5.526 | 12.693 / 13.138 | 78.002 / 80.723 | 50000 |
| region | 0.255 / 0.287 | 1.185 / 1.473 | 2.464 / 2.745 | 14.809 / 16.015 | 5796 |
| rare | 0.167 / 0.172 | 0.651 / 0.758 | 1.297 / 1.421 | 6.811 / 7.359 | 2 |
| absent | 0.165 / 0.174 | 0.644 / 0.663 | 1.288 / 1.416 | 6.790 / 7.341 | 0 |
| clear | 1.066 / 1.180 | 4.830 / 5.259 | 12.665 / 13.183 | 74.986 / 77.286 | 50000 |
| created | 0.202 / 0.207 | 0.931 / 0.975 | 2.183 / 2.318 | 12.316 / 13.204 | 50000 |
| broadCreated | 0.288 / 0.293 | 1.268 / 1.394 | 2.813 / 2.982 | 17.128 / 18.393 | 50000 |
| modified | 0.166 / 0.187 | 0.808 / 0.926 | 1.946 / 2.188 | 12.579 / 13.846 | 50000 |
| missingSort | 0.077 / 0.082 | 0.410 / 0.433 | 0.862 / 1.023 | 5.024 / 5.605 | 50000 |
| missing | 0.592 / 0.617 | 3.115 / 3.466 | 8.257 / 8.943 | 51.386 / 56.083 | 33333 |
| combined | 0.075 / 0.078 | 0.287 / 0.478 | 0.601 / 0.648 | 3.933 / 5.012 | 1667 |
| folder | 0.079 / 0.086 | 0.407 / 0.541 | 0.991 / 1.209 | 7.088 / 8.841 | 5000 |
| backup | 0.212 / 0.288 | 1.052 / 1.390 | 2.740 / 3.057 | 17.923 / 19.428 | 12500 |

### Mixed

| Case | 1000 | 10000 | 50000 | Matches at 50000 |
|---|---:|---:|---:|---:|
| broad | 3.150 / 3.362 | 37.560 / 38.646 | 232.791 / 241.148 | 50000 |
| region | 0.594 / 0.608 | 5.729 / 5.811 | 36.593 / 39.368 | 5796 |
| rare | 0.288 / 0.296 | 2.256 / 2.320 | 11.630 / 12.434 | 2 |
| absent | 0.285 / 0.295 | 2.256 / 2.386 | 11.331 / 12.613 | 0 |
| clear | 3.263 / 3.621 | 36.392 / 37.165 | 223.397 / 230.676 | 50000 |
| created | 0.203 / 0.229 | 2.225 / 2.334 | 11.983 / 12.448 | 50000 |
| broadCreated | 0.406 / 0.420 | 3.797 / 3.957 | 21.155 / 22.159 | 50000 |
| modified | 0.181 / 0.186 | 1.978 / 1.992 | 12.233 / 12.503 | 50000 |
| missingSort | 0.076 / 0.079 | 0.900 / 0.983 | 4.777 / 5.314 | 50000 |
| missing | 1.624 / 1.793 | 24.735 / 25.059 | 157.050 / 162.889 | 33333 |
| combined | 0.072 / 0.077 | 0.607 / 0.643 | 3.853 / 5.299 | 1667 |
| folder | 0.081 / 0.099 | 1.008 / 1.085 | 7.040 / 8.856 | 5000 |
| backup | 0.576 / 0.622 | 7.815 / 8.243 | 51.921 / 55.613 | 12500 |

### Repeated

| Case | 4220 | Matches at 4220 |
|---|---:|---:|
| broad | 3.322 / 3.623 | 4220 |
| region | 0.991 / 1.196 | 547 |
| rare | 0.722 / 0.757 | 158 |
| absent | 0.660 / 0.869 | 0 |
| clear | 3.407 / 3.720 | 4220 |
| created | 0.927 / 0.954 | 4220 |
| broadCreated | 1.276 / 1.324 | 4220 |
| modified | 0.807 / 0.950 | 4220 |
| missingSort | 0.404 / 0.419 | 4220 |
| missing | 2.035 / 2.252 | 2813 |
| combined | 0.272 / 0.281 | 141 |
| folder | 0.433 / 0.521 | 422 |
| backup | 0.705 / 0.852 | 1055 |
