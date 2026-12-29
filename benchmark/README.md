# Reproduction on Windows

Run from the package root with the existing resolved package configuration, installed Flutter Windows toolchain and Python 3. No pub get or production entry point needed. Run one command at a time. Use a fresh output location for each run.

~~~powershell
./benchmark/windows.ps1 > release.log
flutter test --no-pub -r expanded benchmark/library_test.dart > debug.log
flutter test --no-pub -r expanded benchmark/media_test.dart > media.log
Get-Content release.log | Where-Object { $_ -like 'SAMPLE *' } | ForEach-Object { $_.Substring(7) } | Set-Content release.jsonl -Encoding utf8NoBOM
python benchmark/summary.py release.jsonl 16
~~~

Use PowerShell 7. Substitute the host logical processor count for 16. Repeat the extraction with debug.log. The tracked windows.jsonl is the Flutter test run. media.txt preserves the MEDIA rows in microseconds. The release script copies the package and Windows runner into a new temporary directory, substitutes a benchmark-only main there, builds and runs a hidden desktop host, then prints the samples. The script depends on the test wrapper text. Inspect after editing that wrapper. The first output line identifies the disposable build directory left for inspection. Fixtures and Hive boxes are removed in finally or teardown.

JSON arrays contain entry count, zero-based trial, mode, elapsed microseconds, before and after RSS bytes, cumulative max RSS bytes, nominal source bytes before title edit, extracted references, cumulative microsecond markers from loader diagnostics, pending cache updates, then Windows process deltas for CPU in 100 ns units, read and write operation counts, read and write transfer bytes. Windows counters use the resolved transitive ffi package. No dependencies were added. Keep diagnostic strings enabled. Missing markers invalidate the summary. Windows allocations and counters have no equivalent in this harness on other systems.
Run `flutter test --no-pub -r expanded benchmark/provider_test.dart` separately. The QUERY rows in query.txt contain size, trial, refresh microseconds and four query times in microseconds. release.jsonl and repeat.jsonl are separate launches of the same benchmark executable in different empty working directories.

## Search and filtering

Run from the package root in PowerShell 7 with the same Windows prerequisites.
The search switch substitutes [search.dart](search.dart) only in the temporary
build. The runner seeds an in-memory library via a Riverpod override. It never
loads a library from disk or initializes Hive.

~~~powershell
flutter test --no-pub -r expanded benchmark/search_test.dart
./benchmark/windows.ps1 -Search > search.log
Get-Content search.log | Where-Object { $_ -match '^\["(ascii|mixed|repeated)",' } | Set-Content search-run.jsonl -Encoding utf8NoBOM
python benchmark/search_summary.py search-run.jsonl
~~~

Each JSON line records corpus, entry count, zero-based trial, scenario, result count
and elapsed microseconds. The smoke test checks all 13 scenarios at 1,000
entries. The release runner also checks identity membership and ordering
after every measurement. The summary requires 20 distinct trials per case
at each size and reports median and nearest-rank p95 milliseconds.
See [search measurements](../docs/perf-search.md) for the workload and limits.

## Refresh after a download

`./benchmark/windows.ps1 -SharedRefresh` builds [shared_refresh.dart](shared_refresh.dart)
in the temporary copy and prints one JSON line for each trial: entries, trial, how many
other entries use the files, then microseconds for the entry itself, the refresh of the
others, sorting the list and the longest time that the main isolate was blocked. After
that, entries with counts, assets, existing assets, a hash of all URLs and paths, and
debug messages. The hash must be the same for two builds. The library is in memory.
See the [results](../docs/performance.md#refresh-after-a-download-29-december-2026).

## Windows desktop UI profile

From the repository root in PowerShell 7 with the matching Flutter package
configuration, run the following commands. Substitute the temporary directory
printed by the first command for `<run>`.

```powershell
./benchmark/desktop.ps1
python benchmark/desktop_summary.py "<run>/samples.log"
```

The runner builds a disposable Windows profile copy and launches a hidden
process for each combination of library size, view and image workload. Allow
several minutes. Results remain in the temporary directory. The VM service
runs locally for heap samples. No live library, settings, network assets or
Hive boxes are needed. The profile uses 128 paths to the bundled app icon
for the cover workload and requires a temporary volume supporting hard links.

The summary checks scenario order, trials, result counts and scroll samples.
It prints median/nearest-rank p95 milliseconds for publication and raster
completion, then build, raster and total frame span during scrolling. The
last two scroll columns count frames with either stage over 1/60 second
and over the display's refresh interval, respectively.
Memory columns in MiB follow empty, loaded, ready, searched, scrolled down,
returned and disposed. See [desktop results](../docs/desktop-profile.md)
for scope and limitations.

On `faster-load`, the grid and list own their reveal controllers. The
harness drives the vertical scroll position attached to the content and
leaves disposal to the widgets. See the [grid comparison](../docs/grid-scroll.md)
for the branch-specific samples. The Backups section uses its own widgets
and is outside this benchmark.

### Grid cost comparison

Run the following from the same environment to compare the Mods and Backups
grids with titles on. The default command above still runs the original matrix.

```powershell
./benchmark/desktop.ps1 -GridCosts
python benchmark/desktop_summary.py "<run>/samples.log"
python -B benchmark/desktop_summary_test.py
```

This switch patches only the disposable copy. It requires the exact source
expressions in both cards, the shared title, settings and the harness. Check
those patches after source changes. The six processes alternate Mods and
Backups for each of `base`, `noCheck` and `noBlur`. The latter two each
change one operation relative to base. The summary adds both scroll passes
pooled by frame, showing frame count, median/p95 build, raster and span
in milliseconds, then the number over the display interval in either stage.
See [grid cost results](../docs/grid-costs.md) for interpretation.
