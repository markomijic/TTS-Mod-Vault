# Search normalization · 19 December 2026

The [library provider](../lib/src/library/library_providers.dart) normalizes
the query once per recomputation. Each [Mod](../lib/src/library/mod.dart)
lazily computes one lowercase title for substring matching and alphabetical
sorting. Replacement entries compute their own lowercase titles after a rename
or reload, even when the path stays the same. The original title, typed query, 500 ms
debounce, filter order and tie comparison were unchanged by normalization.

## Findings

Title caching accounted for most of the broad-search speedup. At 10,000
mixed-character titles, median broad alphabetical search fell from 37.756 ms
to 7.2125 ms with title caching alone and 6.739 ms with both changes.
Clearing the query skips substring matching and still benefits from cached
sort keys. At 50,000 mixed titles the combined broad search still takes
39.162 ms. See the [subsequent order reuse measurements](search-order.md).

The query-only speedup is less certain. For 10,000 ASCII entries the broad
query went from 12.828 to 11.954 ms, but clearing the query also dropped
from 12.7945 to 11.7335 ms without the repeated conversion. Treat the
query-only measurements as observations rather than an isolated estimate
of time saved. The combined build was also slightly slower than title-only
on some selective queries.

These are warm provider timings. The initial alphabetical read populates
the title fields before timing. Each Mod now has one more field and can
retain a lowercase string until it is discarded. Cold initialization cost,
retained heap, typing latency and frame times were not measured. The query
change only affects nonempty queries. Cases such as numeric sorting with
an empty query act as controls for variation between launches. Each build
has one reported launch, so small differences can reflect host load or GC.

## Independent measurements

Four Windows release builds used the [same search workload](perf-search.md#measurement-boundary)
and synthetic inputs on the same host. The baseline uses b8738db with the
existing local dependency and localization edits. The reported runs used fresh
processes in baseline, title-only, combined and query-only order. We discarded
an earlier query-only run that overlapped test execution and repeated it
using the same release binary. Run the [search benchmark](../benchmark/README.md#search-and-filtering)
and pass each raw file to the existing summary script to check the full matrix.

| Build and raw samples | Query | Title |
|---|---|---|
| [Baseline](../benchmark/normalization/base.jsonl) | Lowercase inside the predicate | Lowercase every lookup and comparison |
| [Query only](../benchmark/normalization/query.jsonl) | Lowercase once before filtering | Baseline |
| [Title only](../benchmark/normalization/title.jsonl) | Baseline | Lazy lowercase field for both operations |
| [Both](../benchmark/normalization/both.jsonl) | Once before filtering | Lazy field |

For the query-only build, replace each use of `.lowercaseSaveName` in the
provider with `.saveName.toLowerCase()` and use the baseline Mod class.
For title only, take the baseline provider and replace the three
`.saveName.toLowerCase()` calls with `.lowercaseSaveName` using the new Mod class.

The medians below use 20 measured trials after two warm-ups. Units are
**microseconds**. A half microsecond comes from averaging the middle two
samples. Reduction compares both changes with the baseline. Each run checks
membership and sort order, and all four result counts agree for every trial.

| Corpus and size | Case | Baseline µs | Query only µs | Title only µs | Both µs | Reduction |
|---|---|---:|---:|---:|---:|---:|
| repeated 4220 | broad | 3291.5 | 3060.0 | 1690.5 | 1676.5 | 49.07% |
| repeated 4220 | absent | 663.0 | 614.5 | 465.0 | 472.0 | 28.81% |
| repeated 4220 | clear | 3537.5 | 2988.5 | 1730.5 | 1762.0 | 50.19% |
| repeated 4220 | broadCreated | 1307.0 | 1239.0 | 1119.0 | 1074.5 | 17.79% |
| repeated 4220 | missing | 2029.0 | 2001.5 | 1096.5 | 1081.0 | 46.72% |
| repeated 4220 | region | 1003.0 | 893.5 | 658.0 | 636.5 | 36.54% |
| repeated 4220 | rare | 737.5 | 661.0 | 501.5 | 509.0 | 30.98% |
| repeated 4220 | folder | 415.0 | 386.5 | 237.0 | 236.0 | 43.13% |
| repeated 4220 | combined | 269.0 | 258.0 | 184.5 | 183.0 | 31.97% |
| repeated 4220 | backup | 705.5 | 650.5 | 409.0 | 389.5 | 44.79% |
| repeated 4220 | created | 934.5 | 965.5 | 938.0 | 895.5 | 4.17% |
| repeated 4220 | modified | 800.5 | 791.0 | 761.0 | 860.0 | -7.43% |
| repeated 4220 | missingSort | 405.0 | 402.0 | 373.5 | 368.5 | 9.01% |
| ascii 1000 | broad | 1837.5 | 940.0 | 486.0 | 499.0 | 72.84% |
| ascii 1000 | absent | 235.5 | 164.0 | 133.5 | 138.0 | 41.40% |
| ascii 1000 | clear | 1814.5 | 1023.5 | 548.5 | 524.5 | 71.09% |
| ascii 1000 | broadCreated | 392.0 | 291.0 | 267.0 | 251.0 | 35.97% |
| ascii 1000 | missing | 1174.0 | 572.5 | 316.5 | 332.0 | 71.72% |
| ascii 1000 | region | 404.0 | 251.5 | 182.5 | 186.0 | 53.96% |
| ascii 1000 | rare | 239.0 | 164.5 | 126.5 | 131.5 | 44.98% |
| ascii 1000 | folder | 145.0 | 78.0 | 61.0 | 64.5 | 55.52% |
| ascii 1000 | combined | 91.5 | 75.0 | 66.0 | 66.0 | 27.87% |
| ascii 1000 | backup | 413.5 | 197.0 | 129.5 | 145.5 | 64.81% |
| ascii 1000 | created | 262.0 | 207.0 | 206.0 | 198.5 | 24.24% |
| ascii 1000 | modified | 251.5 | 187.5 | 183.0 | 181.5 | 27.83% |
| ascii 1000 | missingSort | 96.5 | 78.5 | 77.5 | 76.5 | 20.73% |
| ascii 4220 | broad | 5224.5 | 4544.5 | 2562.0 | 2373.0 | 54.58% |
| ascii 4220 | absent | 658.0 | 569.5 | 493.5 | 465.5 | 29.26% |
| ascii 4220 | clear | 4969.5 | 4652.0 | 2605.0 | 2517.0 | 49.35% |
| ascii 4220 | broadCreated | 1303.0 | 1228.5 | 1168.5 | 1069.0 | 17.96% |
| ascii 4220 | missing | 3286.5 | 2970.5 | 1713.5 | 1615.5 | 50.84% |
| ascii 4220 | region | 1195.0 | 1036.0 | 751.0 | 720.0 | 39.75% |
| ascii 4220 | rare | 667.5 | 573.0 | 518.0 | 469.5 | 29.66% |
| ascii 4220 | folder | 412.5 | 365.0 | 276.0 | 237.0 | 42.55% |
| ascii 4220 | combined | 290.0 | 254.5 | 242.0 | 197.5 | 31.90% |
| ascii 4220 | backup | 1107.5 | 978.5 | 620.0 | 581.0 | 47.54% |
| ascii 4220 | created | 950.5 | 958.0 | 881.0 | 896.5 | 5.68% |
| ascii 4220 | modified | 826.5 | 801.0 | 788.0 | 809.0 | 2.12% |
| ascii 4220 | missingSort | 415.0 | 385.0 | 415.0 | 365.5 | 11.93% |
| mixed 1000 | broad | 5409.5 | 3078.5 | 591.5 | 568.5 | 89.49% |
| mixed 1000 | absent | 387.0 | 277.0 | 126.0 | 130.5 | 66.28% |
| mixed 1000 | clear | 5149.5 | 3276.0 | 592.5 | 540.0 | 89.51% |
| mixed 1000 | broadCreated | 548.5 | 409.0 | 260.5 | 248.0 | 54.79% |
| mixed 1000 | missing | 2476.5 | 1608.5 | 394.5 | 381.5 | 84.60% |
| mixed 1000 | region | 841.0 | 581.5 | 181.5 | 175.0 | 79.19% |
| mixed 1000 | rare | 369.5 | 280.0 | 128.0 | 132.0 | 64.28% |
| mixed 1000 | folder | 148.5 | 78.0 | 62.0 | 64.5 | 56.57% |
| mixed 1000 | combined | 86.0 | 73.0 | 57.0 | 62.0 | 27.91% |
| mixed 1000 | backup | 987.5 | 567.0 | 161.0 | 148.5 | 84.96% |
| mixed 1000 | created | 275.5 | 208.0 | 203.5 | 200.0 | 27.40% |
| mixed 1000 | modified | 258.0 | 185.5 | 181.5 | 183.5 | 28.88% |
| mixed 1000 | missingSort | 93.0 | 76.5 | 72.0 | 78.0 | 16.13% |
| ascii 10000 | broad | 12828.0 | 11954.0 | 6547.5 | 6374.0 | 50.31% |
| ascii 10000 | absent | 1315.5 | 1266.0 | 985.5 | 1065.0 | 19.04% |
| ascii 10000 | clear | 12794.5 | 11733.5 | 6403.0 | 6369.5 | 50.22% |
| ascii 10000 | broadCreated | 2828.5 | 2813.5 | 2652.5 | 2559.0 | 9.53% |
| ascii 10000 | missing | 8643.5 | 7927.0 | 4261.0 | 4203.5 | 51.37% |
| ascii 10000 | region | 2513.5 | 2226.0 | 1655.0 | 1648.0 | 34.43% |
| ascii 10000 | rare | 1314.0 | 1241.0 | 938.0 | 1057.5 | 19.52% |
| ascii 10000 | folder | 1006.5 | 933.5 | 628.5 | 615.0 | 38.90% |
| ascii 10000 | combined | 623.0 | 584.0 | 466.0 | 463.0 | 25.68% |
| ascii 10000 | backup | 2847.0 | 2525.0 | 1577.5 | 1514.0 | 46.82% |
| ascii 10000 | created | 2204.0 | 2289.5 | 2113.0 | 2262.0 | -2.63% |
| ascii 10000 | modified | 1949.0 | 1990.5 | 1978.0 | 1951.5 | -0.13% |
| ascii 10000 | missingSort | 861.0 | 891.5 | 816.5 | 907.5 | -5.40% |
| mixed 10000 | broad | 37756.0 | 37254.5 | 7212.5 | 6739.0 | 82.15% |
| mixed 10000 | absent | 2303.0 | 2191.5 | 1070.0 | 1106.0 | 51.98% |
| mixed 10000 | clear | 36890.0 | 36122.0 | 7143.5 | 6425.5 | 82.58% |
| mixed 10000 | broadCreated | 3878.0 | 3885.0 | 2867.0 | 2621.5 | 32.40% |
| mixed 10000 | missing | 25319.0 | 24725.5 | 4749.5 | 4279.0 | 83.10% |
| mixed 10000 | region | 5790.0 | 5499.0 | 1726.5 | 1673.5 | 71.10% |
| mixed 10000 | rare | 2404.0 | 2155.0 | 990.0 | 1086.0 | 54.83% |
| mixed 10000 | folder | 1015.5 | 954.5 | 677.0 | 623.0 | 38.65% |
| mixed 10000 | combined | 610.5 | 592.5 | 473.5 | 464.5 | 23.91% |
| mixed 10000 | backup | 8112.0 | 7721.0 | 1748.0 | 1555.5 | 80.82% |
| mixed 10000 | created | 2346.5 | 2326.0 | 2246.0 | 2253.5 | 3.96% |
| mixed 10000 | modified | 1981.0 | 2007.5 | 2058.0 | 1955.5 | 1.29% |
| mixed 10000 | missingSort | 912.0 | 926.0 | 900.5 | 911.0 | 0.11% |
| ascii 50000 | broad | 79099.5 | 72050.5 | 38852.0 | 38082.5 | 51.85% |
| ascii 50000 | absent | 6630.5 | 6183.5 | 4712.5 | 4755.0 | 28.29% |
| ascii 50000 | clear | 77743.0 | 70102.0 | 36907.0 | 36667.5 | 52.83% |
| ascii 50000 | broadCreated | 16749.5 | 16399.5 | 14512.0 | 13699.5 | 18.21% |
| ascii 50000 | missing | 52951.5 | 48362.5 | 26583.0 | 26540.5 | 49.88% |
| ascii 50000 | region | 15390.0 | 13292.5 | 8804.5 | 8475.5 | 44.93% |
| ascii 50000 | rare | 6867.0 | 6208.5 | 4715.5 | 4728.0 | 31.15% |
| ascii 50000 | folder | 7234.5 | 6499.5 | 4360.0 | 4230.5 | 41.52% |
| ascii 50000 | combined | 3935.5 | 3514.0 | 4269.0 | 3253.5 | 17.33% |
| ascii 50000 | backup | 18360.0 | 16310.0 | 9827.0 | 9514.5 | 48.18% |
| ascii 50000 | created | 12337.5 | 12494.0 | 12396.0 | 12065.5 | 2.20% |
| ascii 50000 | modified | 12565.5 | 12476.5 | 12121.5 | 12061.5 | 4.01% |
| ascii 50000 | missingSort | 4622.5 | 4869.5 | 4759.5 | 4542.0 | 1.74% |
| mixed 50000 | broad | 251687.5 | 228105.5 | 42359.5 | 39162.0 | 84.44% |
| mixed 50000 | absent | 13398.5 | 11161.0 | 4934.0 | 4890.5 | 63.50% |
| mixed 50000 | clear | 241396.5 | 222117.0 | 40257.0 | 37106.5 | 84.63% |
| mixed 50000 | broadCreated | 24424.5 | 21003.5 | 14753.0 | 13911.0 | 43.04% |
| mixed 50000 | missing | 168320.0 | 152899.5 | 28725.5 | 27085.0 | 83.91% |
| mixed 50000 | region | 40224.5 | 35314.5 | 9226.0 | 8445.0 | 79.01% |
| mixed 50000 | rare | 14377.5 | 11118.0 | 4924.5 | 4773.0 | 66.80% |
| mixed 50000 | folder | 9805.5 | 6710.0 | 4762.0 | 4184.0 | 57.33% |
| mixed 50000 | combined | 6062.0 | 3629.0 | 3668.0 | 3247.5 | 46.43% |
| mixed 50000 | backup | 55876.5 | 51266.5 | 10793.5 | 9714.5 | 82.61% |
| mixed 50000 | created | 12454.5 | 12621.5 | 12565.5 | 11982.5 | 3.79% |
| mixed 50000 | modified | 12727.5 | 12380.5 | 12071.0 | 11940.5 | 6.18% |
| mixed 50000 | missingSort | 4901.5 | 4896.0 | 5004.0 | 4587.5 | 6.41% |
