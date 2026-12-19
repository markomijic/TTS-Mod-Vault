# Reusing library order across searches

[Library providers](../lib/src/library/library_providers.dart) retain one
ordered list of references for the active snapshot, tab, filters and sort
option. Updating any of those inputs discards the order. The empty query
populates it. Starting with a nonempty query sorts only its matches until
the query is cleared. Consumers get their own lists, so mutating a returned
list cannot change the cache or the library.

An all-match search can reuse the complete order. A strict subset can also
reuse it when all matching sort keys are distinct. Dart list sorting is
unstable, so equal keys can change relative order when other entries are
removed. If both a tie and an exclusion occur, the provider stops scanning
the cached order and filters and sorts from the original source. This can
add a partial scan to a tied search. The [regression tests](../test/library/sorted_search_test.dart)
compare exact object order for all four sorts, including ties.

## Windows release measurements

The [existing benchmark](../benchmark/README.md#search-and-filtering) ran
in separate processes with the [same workload](perf-search.md#workloads)
on the same Windows machine. Compare [3becccc](../benchmark/order-before.jsonl)
with the [updated provider](../benchmark/order-after.jsonl). Each build
included the existing local dependency and localization edits. Each case
has two warm-ups and 20 measured trials. Timers include the state change
and synchronous provider read. They exclude debounce, widget rendering
and membership and order checks. This run measures neither retained heap
nor end-to-end input latency.

Broad queries and clearing benefited most. At 50,000 mixed entries, the
median broad search fell from 39.179 ms to 4.5285 ms. Clearing fell from
37.7615 ms to 0.3215 ms. A regional search matching 5,796 titles took
4.626 ms, down from 8.682 ms.

There are trade-offs. Keeping a private copy adds one list of references
and a copy when the order is rebuilt. Changing filters or sort mode still
requires a fresh sort. At 50,000 mixed entries, combined filtering rose
from 3.8005 to 4.987 ms. At 4,220 repeated entries the tied regional
query rose from 0.6485 to 0.849 ms. Rare and absent queries have little
sorting to avoid. Each version had one measured launch, so differences
include between-run variability.

## Median times

See [scenario definitions](perf-search.md#workloads). Negative reductions
mean a longer time after the change. All 2,080 corresponding result counts
matched. Times are in microseconds.

| Corpus and size | Case | Before µs | After µs | Reduction |
|---|---|---:|---:|---:|
| ascii 1000 | broad | 967.0 | 168.5 | 82.57% |
| ascii 1000 | region | 277.5 | 171.0 | 38.38% |
| ascii 1000 | rare | 191.5 | 175.5 | 8.36% |
| ascii 1000 | absent | 194.5 | 179.5 | 7.71% |
| ascii 1000 | clear | 883.5 | 20.0 | 97.74% |
| ascii 1000 | created | 269.0 | 277.5 | -3.16% |
| ascii 1000 | broadCreated | 346.5 | 125.0 | 63.92% |
| ascii 1000 | modified | 256.5 | 260.0 | -1.36% |
| ascii 1000 | missingSort | 96.0 | 102.0 | -6.25% |
| ascii 1000 | missing | 607.0 | 538.5 | 11.29% |
| ascii 1000 | combined | 82.0 | 80.5 | 1.83% |
| ascii 1000 | folder | 97.0 | 95.0 | 2.06% |
| ascii 1000 | backup | 238.5 | 227.0 | 4.82% |
| mixed 1000 | broad | 576.0 | 102.5 | 82.20% |
| mixed 1000 | region | 179.5 | 123.0 | 31.48% |
| mixed 1000 | rare | 132.5 | 136.0 | -2.64% |
| mixed 1000 | absent | 132.5 | 135.0 | -1.89% |
| mixed 1000 | clear | 555.0 | 17.0 | 96.94% |
| mixed 1000 | created | 208.0 | 211.0 | -1.44% |
| mixed 1000 | broadCreated | 254.0 | 97.0 | 61.81% |
| mixed 1000 | modified | 187.0 | 199.5 | -6.68% |
| mixed 1000 | missingSort | 79.0 | 90.5 | -14.56% |
| mixed 1000 | missing | 370.0 | 374.0 | -1.08% |
| mixed 1000 | combined | 64.5 | 85.0 | -31.78% |
| mixed 1000 | folder | 65.5 | 62.0 | 5.34% |
| mixed 1000 | backup | 151.5 | 143.0 | 5.61% |
| ascii 4220 | broad | 3305.0 | 444.0 | 86.57% |
| ascii 4220 | region | 754.0 | 468.0 | 37.93% |
| ascii 4220 | rare | 490.5 | 493.0 | -0.51% |
| ascii 4220 | absent | 568.5 | 491.0 | 13.63% |
| ascii 4220 | clear | 2628.0 | 23.0 | 99.12% |
| ascii 4220 | created | 1080.0 | 949.0 | 12.13% |
| ascii 4220 | broadCreated | 1191.5 | 373.5 | 68.65% |
| ascii 4220 | modified | 855.5 | 961.0 | -12.33% |
| ascii 4220 | missingSort | 473.0 | 398.5 | 15.75% |
| ascii 4220 | missing | 1725.0 | 1777.5 | -3.04% |
| ascii 4220 | combined | 201.0 | 200.0 | 0.50% |
| ascii 4220 | folder | 304.5 | 261.0 | 14.29% |
| ascii 4220 | backup | 634.5 | 613.5 | 3.31% |
| repeated 4220 | broad | 1709.0 | 267.5 | 84.35% |
| repeated 4220 | region | 648.5 | 849.0 | -30.92% |
| repeated 4220 | rare | 516.5 | 662.5 | -28.27% |
| repeated 4220 | absent | 485.5 | 509.0 | -4.84% |
| repeated 4220 | clear | 1722.0 | 28.0 | 98.37% |
| repeated 4220 | created | 886.0 | 891.0 | -0.56% |
| repeated 4220 | broadCreated | 1044.0 | 373.0 | 64.27% |
| repeated 4220 | modified | 751.0 | 1007.0 | -34.09% |
| repeated 4220 | missingSort | 373.0 | 388.5 | -4.16% |
| repeated 4220 | missing | 1136.5 | 1106.5 | 2.64% |
| repeated 4220 | combined | 188.0 | 187.5 | 0.27% |
| repeated 4220 | folder | 243.0 | 244.5 | -0.62% |
| repeated 4220 | backup | 417.0 | 399.0 | 4.32% |
| ascii 10000 | broad | 6798.0 | 1010.5 | 85.14% |
| ascii 10000 | region | 1603.5 | 1064.5 | 33.61% |
| ascii 10000 | rare | 1019.5 | 1122.5 | -10.10% |
| ascii 10000 | absent | 1022.5 | 1141.0 | -11.59% |
| ascii 10000 | clear | 6507.0 | 38.5 | 99.41% |
| ascii 10000 | created | 2117.5 | 2296.5 | -8.45% |
| ascii 10000 | broadCreated | 2504.5 | 821.5 | 67.20% |
| ascii 10000 | modified | 1992.5 | 2256.5 | -13.25% |
| ascii 10000 | missingSort | 876.5 | 941.0 | -7.36% |
| ascii 10000 | missing | 4491.5 | 4450.0 | 0.92% |
| ascii 10000 | combined | 478.5 | 483.0 | -0.94% |
| ascii 10000 | folder | 636.0 | 644.5 | -1.34% |
| ascii 10000 | backup | 1656.5 | 1594.0 | 3.77% |
| mixed 10000 | broad | 6621.0 | 988.5 | 85.07% |
| mixed 10000 | region | 1633.5 | 1131.0 | 30.76% |
| mixed 10000 | rare | 1052.5 | 1227.0 | -16.58% |
| mixed 10000 | absent | 1103.0 | 1206.0 | -9.34% |
| mixed 10000 | clear | 6499.5 | 36.0 | 99.45% |
| mixed 10000 | created | 2225.0 | 2259.5 | -1.55% |
| mixed 10000 | broadCreated | 2621.0 | 942.5 | 64.04% |
| mixed 10000 | modified | 1977.5 | 2358.5 | -19.27% |
| mixed 10000 | missingSort | 912.0 | 919.5 | -0.82% |
| mixed 10000 | missing | 4539.5 | 4474.5 | 1.43% |
| mixed 10000 | combined | 477.0 | 492.5 | -3.25% |
| mixed 10000 | folder | 635.5 | 651.5 | -2.52% |
| mixed 10000 | backup | 1692.5 | 1611.0 | 4.82% |
| ascii 50000 | broad | 39252.5 | 4533.0 | 88.45% |
| ascii 50000 | region | 8625.0 | 4236.5 | 50.88% |
| ascii 50000 | rare | 4867.5 | 4475.0 | 8.06% |
| ascii 50000 | absent | 4826.0 | 4562.0 | 5.47% |
| ascii 50000 | clear | 37702.5 | 320.0 | 99.15% |
| ascii 50000 | created | 12369.0 | 12966.0 | -4.83% |
| ascii 50000 | broadCreated | 14116.0 | 3528.0 | 75.01% |
| ascii 50000 | modified | 12539.0 | 13434.0 | -7.14% |
| ascii 50000 | missingSort | 5011.5 | 5393.0 | -7.61% |
| ascii 50000 | missing | 27443.0 | 28218.0 | -2.82% |
| ascii 50000 | combined | 4749.5 | 5413.5 | -13.98% |
| ascii 50000 | folder | 4973.5 | 5266.5 | -5.89% |
| ascii 50000 | backup | 10130.5 | 10294.5 | -1.62% |
| mixed 50000 | broad | 39179.0 | 4528.5 | 88.44% |
| mixed 50000 | region | 8682.0 | 4626.0 | 46.72% |
| mixed 50000 | rare | 4959.0 | 4922.5 | 0.74% |
| mixed 50000 | absent | 4994.0 | 4988.0 | 0.12% |
| mixed 50000 | clear | 37761.5 | 321.5 | 99.15% |
| mixed 50000 | created | 12291.5 | 12809.5 | -4.21% |
| mixed 50000 | broadCreated | 14304.0 | 4070.0 | 71.55% |
| mixed 50000 | modified | 12393.0 | 13283.0 | -7.18% |
| mixed 50000 | missingSort | 5056.5 | 5266.5 | -4.15% |
| mixed 50000 | missing | 27517.0 | 28143.0 | -2.27% |
| mixed 50000 | combined | 3800.5 | 4987.0 | -31.22% |
| mixed 50000 | folder | 4629.5 | 5404.5 | -16.74% |
| mixed 50000 | backup | 10120.0 | 10069.0 | 0.50% |
