# TTS Mod Vault performance baseline · 15 December 2026

This assessment records the application at a9e4ffc before optimization.
Priorities 1 and 2 have since been implemented. See the
[before and after measurements](performance.md#refresh-and-download-changes-15-december-2026).

## Decision

Start with the publication delay and download readback. For large libraries prioritize the metadata path. The current URL cache works, yet the application still inspects every definition before using it. No critical defect, leak or framework limitation was established.

| Priority | Severity and scope | Evidence and likely return | Effort, trade-off and risk |
|---|---|---|---|
| 1 | High · quick win | lib/src/library/library.dart:118–126 waits before publishing. Warm 100-entry provider median 502.5 ms. Publish when ready and delay only the indicator. Savings bounded by the unused portion of 500 ms. | Small, low memory cost, medium UI risk. Test selection, rapid refresh, busy state and flicker. No benefit above the floor. |
| 2 | High · quick win | lib/src/downloads/download.dart:315–335 reads an entire file for 100 bytes. Paired 16 MiB proxy saved 7.88 ms median and avoids requesting almost 16 MiB per completion. | Small, low risk. Close the handle before cleanup or rename and preserve cancellation and HTML checks. |
| 3 | High · moderate refactor | lib/src/library/loading/library_isolates.dart:530–612 and library_loader.dart:83–95. Headers and cache lookup took 729 ms of 983 ms warm at 10k. Test bounded prefix reads with fallback and a single pass on known misses. | Medium to large, high invalidation risk. Preserve embedded dates, malformed input handling and preview changes. No body retention. The phase time is an upper bound, not a savings forecast. |
| 4 | Medium · quick win | Same isolates file:540–545,744–807. Reuse the stat size for batching. Removes 10k duplicate length requests from a 126 ms warm preparation phase that also distributes work. | Small, one integer per header, medium race risk. Exercise disappearing files and incomplete scans. |
| 5 | High · moderate refactor | lib/src/app/startup/splash_page.dart:49–74. Decouple optional release lookup from folder validation and loading. Potentially hides the overlapping network wait. No measured frequency or latency. | Medium, little extra memory, medium lifecycle risk. Preserve consent, error handling and prompt ordering. |

See the independent [library and storage](perf-library.md), [desktop and previews](perf-ui.md) and [transfer and archive](perf-io.md) assessments for source locations, alternatives, risks and validation plans. The recommendations above supersede exploratory priorities. No production changes were made.

## Release measurements

Windows 11 Pro 10.0.26300, Ryzen 7 5700X3D, 8 cores and 16 logical processors, about 32 GiB RAM, SSD storage (WDS100T1XHE and ADATA SU630), system temp fixtures. Flutter stable 3.50.3, Dart 3.14.3. Main a9e4ffc following shared Dio and in-memory Workshop thumbnail changes. Existing local version 2.2.0-dev2+1, file_picker_darwin lock 2.7.1 and localization working-tree flags retained. Existing package configuration, no dependency resolution. [Reproduction and raw schema](../benchmark/README.md).

First [Release run](../benchmark/release.jsonl), custom hidden Windows host executing loadLibrary. Each cell is a median of five except min–max. With five samples the nearest-rank p95 is the maximum and is unstable. Phase times in ms are independently summarized and need not sum to total. CPU ms combine threads, CPU % uses all 16 logical processors. Coarse process CPU ticks make short intervals noisy. Process transfer counters include cached I/O and other handles. Rounded zeros can hide small writes.

| Entries and cache | Range ms | Total ms | Scan | Headers + lookup | Prep | Workers | Tail | CPU ms | CPU % | End MiB | Read MiB | Write MiB | Reads |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 100 cold | 51.9 to 168.5 | 52.71 | 1.7 | 7.74 | 1.47 | 39.86 | 1.7 | 125.0 | 13.33 | 88.72 | 1.03 | 0.1 | 302 |
| 100 warm | 13.4 to 20.1 | 17.7 | 1.49 | 8.18 | 1.78 | 5.45 | 0.82 | 140.62 | 43.65 | 88.85 | 0.52 | 0.0 | 202 |
| 100 one | 19.3 to 23.2 | 21.44 | 1.63 | 10.66 | 1.64 | 6.38 | 1.07 | 93.75 | 30.43 | 87.3 | 0.61 | 0.0 | 203 |
| 1000 cold | 142.2 to 1222.0 | 148.5 | 4.61 | 68.43 | 15.26 | 46.41 | 14.82 | 1234.38 | 50.56 | 102.41 | 10.46 | 1.08 | 3020 |
| 1000 warm | 103.2 to 109.7 | 106.51 | 4.74 | 75.33 | 13.37 | 10.79 | 3.45 | 796.88 | 46.76 | 103.79 | 5.23 | 0.0 | 2020 |
| 1000 one | 100.5 to 110.4 | 105.62 | 5.08 | 72.28 | 14.31 | 10.27 | 3.66 | 750.0 | 44.7 | 104.74 | 5.33 | 0.0 | 2021 |
| 5000 cold | 641.5 to 4844.3 | 672.62 | 16.06 | 333.91 | 62.07 | 181.75 | 63.85 | 5312.5 | 50.29 | 135.89 | 52.49 | 5.49 | 15100 |
| 5000 warm | 472.8 to 483.8 | 480.9 | 15.57 | 349.84 | 62.62 | 36.36 | 18.17 | 3484.38 | 45.28 | 152.83 | 26.24 | 0.0 | 10100 |
| 5000 one | 473.9 to 519.8 | 484.3 | 14.35 | 357.22 | 62.92 | 34.36 | 17.74 | 3109.38 | 37.39 | 137.53 | 26.34 | 0.0 | 10101 |
| 10000 cold | 1310.5 to 6524.6 | 1348.58 | 27.96 | 686.22 | 118.87 | 378.44 | 130.07 | 10234.38 | 48.54 | 174.39 | 105.03 | 11.0 | 30200 |
| 10000 warm | 973.3 to 1038.7 | 982.63 | 27.23 | 728.61 | 126.13 | 66.25 | 38.1 | 6953.12 | 42.54 | 211.71 | 52.51 | 0.0 | 20200 |
| 10000 one | 988.9 to 1005.9 | 1003.63 | 27.21 | 733.1 | 125.45 | 69.55 | 37.68 | 6890.62 | 42.86 | 178.08 | 52.61 | 0.0 | 20201 |

Maximum recorded process high-water mark 255.6 MiB.

### How to interpret the runs

Each process grows one synthetic tree through 100, 1,000, 5,000 and 10,000 entries. 80% Workshop, 20% Saves, no Saved Objects. Every third file compact, others indented. Description lengths 500, 8,000 and 100,000 ASCII characters. Each definition references 4–32 images including three shared URLs, every fifth references a PDF. All unavailable in this loader test. Respectively 1,716, 18,095, 90,898 and 181,940 references. The 10k corpus totals 55,064,801 bytes. Fixtures model reference density and size variation, with simple object structure and early dates. Real scripts, deep bags, missing dates and larger files could behave differently.

Five new temporary Hive roots per size. Each trial runs cold (empty initialized boxes), warm (unchanged), then one (full refresh after changing the approximately 100 KB first definition's title and length). Restore original between trials. Fixed order, no OS cache flush. Checks cover counts, references, skipped files, warnings, changed title and n/0/1 pending updates. An early pilot failed repeated edits and was discarded. Reviewers checked the corrected assertions, counter units, timing boundaries and results.

Stopwatch encloses loader invocation through returned snapshot. Excludes fixture creation, Hive opening, backup matching, asset enumeration, UI and provider floor. Markers at lib/src/library/loading/library_loader.dart:72,95,156,171 partition directory scan, header workers plus legacy binding and cache/preferences lookup, adaptive batching and worker input construction, parallel processing, then merge, writes, enrichment and pruning. Includes scheduling and isolate traffic. No phase measures just Hive or just JSON. Warm reads equal the source byte count at 10k, cold reads twice that. This is consistent with buffered metadata reads plus URL extraction on misses. Warm 10k throughput was about 10,177 entries/s against 7,415 empty-cache. The median reduction was 27%. One changed entry saved little over a full warm scan because only extraction and writes become sparse. Direct single indexing follows a different path.

**First access deserves a separate investigation.** At each new size the first empty-box pass took 169, 1,222, 4,844 and 6,525 ms. A [fresh process repeat](../benchmark/repeat.jsonl) recorded 147, 1,070, 4,985 and 6,303 ms. Only 100, 900, 4,000 and 5,000 definitions respectively were newly added. At 10k the first header/lookup interval took 5,826 and 5,663 ms. This recurred with similar transfer counts to later cold runs. The cause remains open. Compare pre-aged fixtures and fresh writes with Windows file I/O and thread wait traces before attributing it to a filesystem filter or changing concurrency. The repeat 10k medians were 1,488/1,127/1,109 ms. Small changes need interleaved comparisons across launches.

RSS includes engine, workers, Hive, fixture allocations and previous trials. First pre-load sample about 74 MiB. Both Release processes reached about 256 MiB. Resident growth is consistent with more retained URLs, asset collections and worker copies, but these runs cannot rank owners or show a leak. The empty availability index excludes a potentially large worker input. No quiescent desktop idle, private/native split or post-GC heap was sampled. The separate [Flutter test loader](../benchmark/windows.jsonl) reached 326 MiB with 10k medians 1,593/1,172/1,186 ms. Keep modes separate.

## Provider, media and archive probes

These Windows Flutter tests use debug/JIT. Each uses disposable fixtures. See [query samples](../benchmark/query.txt) and [media samples](../benchmark/media.txt). Five observations per reported median, min–max in parentheses.

* The provider test uses Workshop only, permuted titles, one image per entry, half present as 64 px PNGs. It validates availability and query counts. After one setup pass at each size, loadModsData including asset scan and publication took 502.52 ms (500.06–502.62) at 100 and 1,029.17 ms (986.66–1,059.90) at 10k. Setup at 10k reused the first 100. No subtraction across unlike fixtures.
* Updating the query and reading filteredModsProvider synchronously at 10k took 8.46 ms (7.84–9.05) for game, 0.82 (0.76–0.86) for game 123, 0.89 (0.69–1.01) for absent and 8.00 (7.04–8.93) clearing it. Broad results cost more, consistent with sorting. Excludes debounce, layout and raster. Avoid caching every query pending profile traces.
* Ten serial first-page renders of one blank 144 × 72 point PDF took 17.63 ms (14.91–64.56) together, excluding initialization. This tiny 72 × 36 pixel result says little about detailed manuals. Test oversized pages and abandoned queued jobs before adding a cache.
* Alternating order across trials, full read versus open/read 100/close on a just-written 16 MiB file took 9.018 ms (7.007–15.863) versus 0.349 (0.296–1.137). Includes length assertions. This isolates the read pattern, excluding string checks, transfer and server behavior.
* Direct verified STORE writing of 100 blank 512 px PNGs, a PDF, Workshop JSON and 16 MiB bundle took 84.59 ms (80.10–173.30), about 189 MiB/s on bundle bytes alone. Excludes lookup, worker launch and catalog, discards progress. After removing fixture sources, import through indexing attempt took 325.93 ms (271.43–935.88), about 49 MiB/s. All 103 restored files checked nonempty, bundle length and last byte checked. No independent full hashes. Different boundaries and one slow import preclude a codec comparison. Keep streaming and verification per the larger historical [measurements](performance.md).

## Coverage and verification

No production startup or live clients were launched. The standalone host deliberately bypasses real initialization and routing. First visible frame, interactivity, full startup, scrolling, tab transitions, rebuild counts and dropped presentations need an isolated UI host with mocked services and platform frame traces. VM allocation, GC and heap attribution require a service-enabled profile run. The release host has no such instrumentation. Physical disk traffic needs OS traces. No controlled HTTP server was exercised, so socket reuse, concurrency, retries and time to cancel are source assessments. No Linux or macOS runs on this Windows host. Recheck path casing, metadata precision, PDF backend and window presentation per platform.

All 104 existing tests passed with flutter test --no-pub. Dart analysis of lib/test and benchmark passed. Graphify checked current. Reproduce independently before setting budgets. Preserve existing narrow widget subscriptions, lazy grids, bounded library cover decoding, shared clients, cache write batching and archive verification while testing the first two changes separately.
