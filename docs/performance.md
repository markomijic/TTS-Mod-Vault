# Measuring TTS Mod Vault performance

Use this protocol to compare a baseline and a candidate. Historical measurements
apply only to the recorded fixture and builds. They set no performance budget.

## Stored URLs again, 29 December 2026

Getting the URLs from the definitions took 6.07 of 6.55 s (median of 5 starts, files in the
system's cache) with a real library: 4,324 mods and 5 saves,
7.3 GB of JSON (median 0.7 MB, largest 65 MB), 1.09 million assets. The synthetic libraries
below have 0.3 MB for each entry, which hid that. The URLs are 129 MB in Hive.

Windows 11 Pro, Ryzen 7 5700X3D, SATA SSD, hidden release builds of `4e679a6` with the
candidate and timers. "Without" is the same build with a cache file that can't be opened.
Median seconds from starting the process until the library is drawn (min to max, starts):

| Start | Without | With | Change |
|---|---:|---:|---:|
| Definitions in the system's cache | 6.34 (6.27 to 6.65, 3) | 1.20 (1.14 to 1.20, 5) | -81% |
| Definitions and URL cache not in the system's cache | 19.47 (1 start) | 1.41 (1.34 to 1.43, 5) | -93% |
| First, which stores the URLs | 6.34 (as above) | 6.52 (6.43 to 6.73, 3) | +3% |

For the second row, the files of a copy of the library were dropped from the system's
cache. A start right after a reboot wasn't measured. The number of assets and of existing
files was the same in all starts. In a trial with the same data, SQLite took 1.18 s and Hive
1.22 s with the files in the system's cache (3 starts), and 2.06 s and 1.48 s without (5 starts).

## Refresh after a download, 29 December 2026

After a download, the other entries that use the same files get new counts, and the
progress bar stays until then. Finding them created a string and a key for every URL
of the library. Now the packed URLs are compared in place, in one worker instead of two.

4,337 synthetic entries with 1.0 million URLs of about 104 characters and 8,501 images,
sized after a real library. Windows 11 Pro, release builds from `4d9743b` and the
candidate, five trials after a warm-up. The baseline had timers in the refresh.
Times of `refreshModsWithSharedAssets` are median ms (min to max):

| Other entries with the files | Before | After | Change |
|---|---:|---:|---:|
| None | 4,291 (4,240 to 4,382) | 479 (458 to 530) | -88.8% |
| 9 | 4,324 (4,255 to 4,385) | 492 (491 to 553) | -88.6% |
| 434 | 4,826 (4,791 to 4,967) | 951 (939 to 1,145) | -80.3% |

Before, the search took 4.2 to 4.4 s of it in every trial, timed inside its worker.
Starting that worker and copying the data to it took about 6 ms more. Building the new
lists in the second worker took about 43 ms for 9 entries and 0.5 s for 434, which this
change leaves as it was. Applying them took 2 to 4 ms. The table shows the comparison in
place and the single worker together, since the search now runs where the lists are built.
From the times above, nearly all of the gain is from the comparison. The entry itself took 5 to 11 ms, sorting the list again
under 2 ms. The main isolate was never blocked for more than 22 ms in either build.
Both builds gave the same counts and paths. Not measured: drawing the window.

Run it with `./benchmark/windows.ps1 -SharedRefresh`. See the
[benchmark guide](../benchmark/README.md#refresh-after-a-download).

## Loading without cached URLs, 25 December 2026

The stored URLs were removed after the measurements below, so every start then
reads all definitions. [They are stored again](#stored-urls-again-29-december-2026) since.
The "Later" rows below don't apply to that version. On an M2 Mac,
release builds, files in the system's cache, medians of 10 starts:

| Library | `main` | Stored URLs | Without | Without, asset files looked up during reading |
|---|---:|---:|---:|---:|
| 10,000 mods | 6.97 s | 3.37 s | 3.44 s | 3.24 s |
| 1,000 mods with 2.9 MB each | 4.66 s | 2.89 s | 3.07 s | 2.96 s |

The last column is the current one. Starts with definitions that aren't in the
system's cache weren't measured. Large ones should be affected most.

## Loading a large library, 25 December 2026

10,000 entries with 2.9 GB of JSON, each with 100 asset files of its own and 10
that are missing. Release builds from `bd3ee70` and the candidate, in a Linux
container with 4 cores and no graphics card. Timed from starting the program
until the grid shows, with the files in the system's cache.

| Start | Before | After |
|---|---:|---:|
| First, without the Vault cache | 40.1 s (1 run) | 3.67 s (3.62 to 3.71, 3 runs) |
| Later | 13.1 s (13.0 to 13.1, 3 runs) | 2.04 s (1.97 to 2.23, 5 runs) |
| Memory when the list shows | 1014 MB | 497 MB |

In a separate run with 12.8 s, matching URLs to files took about 5 s, listing the
asset folders 4 to 5 s, headers 1.5 s and opening the cache 0.9 s. These overlap
in part. The changes weren't each measured against the baseline, because the
workers, the file map and the cache format depend on each other. Listing is the
exception: with Dart's listing instead of `readdir`, later starts took 4.61 s
instead of 2.14 s (6 runs each) and first starts 5.38 s instead of 4.29 s (3 each).

The same comparison on an M2 Mac, release builds, files in the system's cache:

| Start | Before | After |
|---|---:|---:|
| First, without the Vault cache | 12.18 s (12.14 to 12.22, 3 runs) | 3.35 s (3.21 to 3.42, 3 runs) |
| Later | 6.55 s (6.51 to 6.61, 5 runs) | 2.90 s (2.89 to 2.92, 5 runs) |
| Memory after a later start | 938 MB | 350 MB |

Both builds gave identical entries, URLs, paths, counts and order for this
library and for a mixed one with saves, saved objects, subfolders, links, Unicode, old
Steam addresses and damaged files. That includes starts with a converted cache.
The Mac gave identical results for the large library.
Not measured: Windows and a library on a hard disk. Windows still lists
folders and reads headers through Dart's asynchronous calls.

## Metadata reads, 15 December 2026

The loader still opens each definition to verify the embedded timestamp.
Stat-only caching would miss same-length edits with restored modification
times. The common path now reads up to 1 KiB, without waiting for a full
line in compact JSON. Late fields, missing dates, legacy Date values and
split characters can still require streaming to EOF. The prefix is fed
back into the decoder in memory. URL extraction on misses is unchanged.

Windows 11 Pro, Ryzen 7 5700X3D, 16 logical processors, 32 GiB RAM, SSD,
Flutter 3.50.3 Release and Dart 3.14.3. Used a45e9da and the same existing
dependency edits for both [isolated loader builds](../benchmark/README.md).
The [baseline](../benchmark/metadata-before.jsonl) was followed by a
[synchronous experiment](../benchmark/metadata-sync.jsonl), then the
[asynchronous candidate](../benchmark/metadata-after.jsonl), a
[candidate repeat](../benchmark/metadata-after-repeat.jsonl) and a
[baseline repeat](../benchmark/metadata-before-repeat.jsonl). Repeats
used the same binaries in new working directories. All ran separately.
The synchronous experiment took 11.59 s on its first 10k pass versus
6.07 s initially, so we kept concurrent asynchronous file operations.

Excluding the experiment, each column below pools two launches of five
trials per scenario. Header time includes preview probes, stat, worker
communication and cache lookup. Times are median ms (total min to max).
Cold uses newly initialized Hive boxes, warm repeats unchanged, and one
changes a single title before a full refresh. Newly written files inflate
the first cold trial at each size. The OS cache was not flushed.

| Entries and cache | Headers before | Total before | Headers after | Total after | Total change |
|---|---:|---:|---:|---:|---:|
| 100 cold | 7.3 | 48.9 (46.0 to 144.0) | 6.4 | 46.6 (43.9 to 158.3) | -4.7% |
| 100 warm | 7.1 | 14.2 (11.8 to 16.8) | 7.4 | 14.5 (13.4 to 16.2) | +2.5% |
| 100 one | 9.3 | 18.2 (15.8 to 20.4) | 8.6 | 17.4 (15.0 to 18.5) | -4.3% |
| 1000 cold | 66.2 | 135.4 (130.0 to 1046.9) | 64.4 | 132.4 (127.8 to 984.0) | -2.2% |
| 1000 warm | 75.5 | 95.4 (88.9 to 101.0) | 69.8 | 89.4 (86.9 to 93.5) | -6.3% |
| 1000 one | 73.1 | 94.7 (89.7 to 103.5) | 68.3 | 89.8 (88.1 to 92.9) | -5.2% |
| 5000 cold | 378.9 | 668.3 (647.0 to 4469.2) | 379.0 | 671.7 (623.9 to 4156.6) | +0.5% |
| 5000 warm | 399.7 | 491.8 (471.2 to 513.8) | 367.9 | 461.1 (436.7 to 521.1) | -6.2% |
| 5000 one | 403.8 | 493.8 (477.9 to 505.8) | 381.1 | 475.5 (442.8 to 498.7) | -3.7% |
| 10000 cold | 782.4 | 1375.1 (1307.7 to 6068.6) | 731.8 | 1319.6 (1247.6 to 6317.4) | -4.0% |
| 10000 warm | 813.9 | 998.0 (963.7 to 1051.6) | 736.0 | 916.6 (882.3 to 989.8) | -8.2% |
| 10000 one | 826.2 | 1011.5 (989.6 to 1068.4) | 763.0 | 951.4 (903.8 to 1003.0) | -5.9% |

At 10,000 warm entries, Windows process reads fell from 52.51 to 9.68 MiB
and from 20,200 to 10,000 operations. These are logical reads, including
EOF reads. Physical disk savings are unknown. All synthetic definitions
have early numeric timestamps and short titles. Libraries with long
headers may see much smaller gains or extra fallback overhead.

## File-size reuse, 15 December 2026

The header worker now passes the byte count from the revision stat to the
batching isolate. This removes one length request per header. It leaves the
50 MiB target, minimum of five before splitting by size, 100-entry cap and
worker distribution unchanged. A missing stat fails header collection.
Empty entries skipped in a mixed batch now prevent pruning.

Windows 11 Pro, Ryzen 7 5700X3D, 16 logical processors, 32 GiB RAM, SSD,
Flutter 3.50.3 Release, Dart 3.14.3. Compared 4edfb8f with the candidate
using the same local dependency edits and [isolated loader](../benchmark/README.md).
Ran [before](../benchmark/size-before.jsonl), [after](../benchmark/size-after.jsonl),
[after again](../benchmark/size-after-repeat.jsonl) and
[before again](../benchmark/size-before-repeat.jsonl) sequentially. Repeats
launch the same binaries in fresh working directories with new fixtures.
Run `python benchmark/summary.py benchmark/size-after.jsonl 16` for one run.

Each cell pools two launches of five trials. Times are medians in ms with
min–max for loader totals. Prep spans the adaptive batching marker through
worker dispatch preparation, including isolate transfer and map construction.
Runs since 25 December 2026 have no such phase and show 0.
Cold means empty initialized Hive boxes. Warm uses the same files and boxes.
One is a full refresh after changing one title. No OS cache flush. Each
launch adds newly written files at each size, which inflates the first
cold trial. The harness excludes UI, Hive opening and asset enumeration.

| Entries and cache | Prep before | Total before | Prep after | Total after | Total change |
|---|---:|---:|---:|---:|---:|
| 100 cold | 1.65 | 50.62 (48.1–154.0) | 0.22 | 47.65 (41.0–148.0) | -5.9% |
| 100 warm | 1.67 | 15.33 (15.0–18.5) | 0.23 | 13.90 (12.2–16.0) | -9.3% |
| 100 one | 1.57 | 19.88 (17.6–22.4) | 0.26 | 17.05 (15.7–19.6) | -14.2% |
| 1000 cold | 13.79 | 148.38 (129.0–1200.1) | 0.58 | 141.13 (118.6–1036.9) | -4.9% |
| 1000 warm | 13.60 | 104.62 (97.5–115.5) | 0.93 | 91.41 (83.4–104.4) | -12.6% |
| 1000 one | 12.72 | 103.09 (95.1–113.4) | 0.96 | 92.79 (81.0–106.6) | -10.0% |
| 5000 cold | 62.36 | 692.84 (633.1–4636.9) | 2.30 | 594.38 (584.9–4480.4) | -14.2% |
| 5000 warm | 64.54 | 512.73 (468.3–551.1) | 4.13 | 423.77 (407.8–501.8) | -17.4% |
| 5000 one | 64.57 | 511.21 (472.2–560.4) | 4.29 | 422.92 (408.8–465.1) | -17.3% |
| 10000 cold | 125.05 | 1440.78 (1323.8–6513.5) | 4.41 | 1216.97 (1189.8–5991.7) | -15.5% |
| 10000 warm | 131.32 | 1074.86 (951.3–1123.4) | 11.17 | 854.11 (824.6–981.7) | -20.5% |
| 10000 one | 132.57 | 1099.02 (960.2–1149.2) | 12.01 | 851.12 (830.3–1023.7) | -22.6% |

At 10,000 warm entries, prep fell by 120 ms (91.5%). Total time fell
by 20.5% in the pooled sample. Header and worker timings varied between
processes, so the entire 221 ms difference cannot be attributed to batching.
The first 1,000-entry warm comparison even went from 99 to 102 ms overall.
Process peak RSS was 252–253 MiB before and 256–259 MiB after. These
lifetime peaks include fixture allocation and do not isolate header costs.
Counts, references and cache update counts matched in all 240 samples.

## Refresh and download changes, 15 December 2026

Windows 11, Ryzen 7 5700X3D, SSD, Flutter 3.50.3 debug tests on a9e4ffc
with the existing local dependency edits. Each comparison ran sequentially
before and after its own production edit. Refresh ran first. Download runs
both included the refresh change and never invoked a library refresh.
Values are median milliseconds (min–max), excluding trial zero for setup.

| Timed operation | Before | After | Interpretation |
|---|---:|---:|---|
| Warm provider refresh, 100 entries | 500.77 (499.98–502.68) | 35.88 (25.62–44.40) | 92.8% shorter |
| Warm provider refresh, 10,000 entries | 1137.79 (1095.68–1180.40) | 1131.26 (1101.74–1171.38) | Overlapping ranges, no demonstrated gain |
| Intercepted 16 MiB image download | 22.20 (21.47–24.68) | 13.82 (12.56–14.45) | 37.7% shorter locally |

Run each separately from the project root with the same SDK and package resolution.

```sh
flutter test --no-pub -r expanded benchmark/provider_test.dart
flutter test --no-pub -r expanded benchmark/download_test.dart
```

The [provider benchmark](../benchmark/provider_test.dart) times five warm
loadModsData calls per size with half the images available. Removing the
500 ms floor affects publication latency only. The [download benchmark](../benchmark/download_test.dart)
times ten downloadFiles calls including temporary writes and rename.
Dio returns an in-memory JPEG-signature payload without network access.
Windows process reads dropped from 16,777,216 to 100 bytes every trial.
Writes stayed at 16,777,216 bytes. These are logical transfers. No physical
disk, memory, live server, frame timing or Release speedup is inferred.

After extracting the header reader for regression testing, a repeat of the
download benchmark measured 13.15 ms (12.57–18.25) and 100 bytes read in
every trial. These samples are labeled `review`.

[Raw samples](../benchmark/optimization.txt) include setup. QUERY records
size, trial, elapsed microseconds and separate filter timings. TRANSFER
records trial, elapsed microseconds and the [process counters](../benchmark/README.md).

## Make the comparison repeatable

- Record commit IDs, local changes, OS, CPU, RAM, storage type, SDK versions,
  dependency resolution and build mode. Use the same host and mode for both.
  Prefer release for end-to-end timings and profile for investigation.
- Use disposable copies of the same fixture. Record entry kinds and counts,
  asset counts and sizes, shared fraction, missing files, archive count and
  relevant settings. Avoid publishing private paths, URLs or content.
- Separate a fresh process, an empty Vault cache and a warm repeat. Clearing
  Vault metadata does not clear the OS filesystem cache. Restore equivalent
  fixture state before comparing runs, especially existing downloads and
  archive replacements.
- Alternate baseline and candidate runs. Aim for five measured runs each
  per scenario. Record raw times, median and range, peak process memory and
  any failed runs. Explain variability or a smaller sample. Keep debug and
  release results separate.

## Where to measure

| Operation | Interval | Vary independently | Correctness checks |
| --- | --- | --- | --- |
| Backup | Accepted destination through closed archive, replacement and catalog update | Many small files, large files, stale index, existing target | Reopen, verify contents, restore, compare counts and warnings, preserve previous target on pre-rename failure |
| Restore | Archive open through final staged replacement and input close | STORE, Deflate, large assets, existing JSON | Check progress, paths, SHA-256 hashes, conflicts and partial failures |
| Download | Start through settled requests and published result | Fixed local responses, concurrency, retries, cancellation during a probe | Compare bytes, skipped and failed items, time to idle and subsequent steps |
| Library refresh | `loadModsData` through published result, then time to first usable list separately | Cold and warm Vault caches, changed JSON, shared assets, nested folders, backup count cache | Compare entry identities, counts, statuses, skipped files, warnings and selection |

For **backups**, time [source lookup](../lib/src/backups/creation/backup_lookup.dart)
separately from [writing](../lib/src/backups/creation/backup_writer.dart).
Lookup reuses valid paths and rescans affected directories. Time verification
from reopening the closed archive through the last checksum and close. Include
isolate startup, progress traffic, both phases and publication in total time.
Record destination storage and OS cache state. Immediate readback can use
cached writes.

For **downloads**, keep response sizes, latency and error schedules fixed.
Record cancellation request to last settled operation separately. Distinguish
URL validation from transfer. Treat public network runs as exploratory.

For **loading**, separate archive counting, asset indexing, JSON discovery,
URL cache hits, worker processing and view rendering. Report startup checks
separately from a manual refresh. Include frame responsiveness when changing
Riverpod subscriptions, thumbnail decoding or progress frequency.

## Thumbnail and rebuild checks

[GridCover](../lib/src/shared/widgets/grid_cover.dart) bounds each decode
dimension at twice the longest physical tile side, rounded up to a 64-pixel
bucket and capped at 4096. `ResizeImagePolicy.fit` preserves aspect ratio
before `BoxFit.cover` crops the result. Small resizes can reuse the same
decode. [List rows](../lib/src/library/ui/list/mods_list_item.dart) and
[image viewer tiles](../lib/src/assets/ui/images_viewer/images_viewer_grid_card.dart)
request heights of 64 and 256 logical pixels scaled by device pixel ratio.

[PDF tiles](../lib/src/assets/ui/pdf_thumbnail.dart) delay initial work by
300 ms to skip brief scrolls. The [renderer](../lib/src/assets/previews/pdf_thumbnail_renderer.dart)
skips cancelled jobs before opening by path and serializes first-page renders.
It scales each page to the physical tile height before PNG encoding, with
ceilings of 36 DPI, 1536 pixels wide and 768 pixels high.
Tiles target 192 logical pixels high and evict decoded images on disposal.
Revisiting a tile can require another render. Measure repeated scrolling
as well as the first pass.

Compare frame times, peak memory and crop quality at multiple display
scales with the same large images. Include wide and tall originals.
Track [card](../lib/src/library/ui/grid/mods_grid_card.dart) rebuilds during
Ctrl-click selection and download progress. Cards watch membership and
individual settings. The [busy flag](../lib/src/app/app_providers.dart)
selects the combined download and URL-check state. Preserve replacement
of selection sets so listeners see changes. The [cover test](../test/shared/grid_cover_test.dart)
checks sizing and reuse, without measuring speed or memory savings.

## Streaming restore measurements, 13 December 2026

The Windows Flutter 3.50.3 Release harness compared the restore code from
`407e9d3` and the [streaming implementation](../lib/src/backups/restore/backup_restore.dart)
in one binary with `archive` 4.7.1. Each process restored the same 3.17 GB
Lands of Evershade STORE archive into a fresh folder on the same volume.
Five pairs alternated order after one excluded warm-up each, with five seconds
between launches and no OS cache flush.

| Restore | Median seconds (range) | Median peak process RSS |
| --- | ---: | ---: |
| Whole archive | 7.055 (6.657–7.358) | 3,917.8 MiB |
| Streaming | 4.585 (4.343–4.959) | 100.9 MiB |

All runs restored 680 files. Both first timed outputs matched every archive
path and SHA-256 digest. Timing covered `restoreBackup`, including worker
startup and progress, excluding app launch, UI and library indexing.
An empty library avoided conflicts. Measure large JSON conflicts separately.

## Verified backup measurements, 13 December 2026

The [STORE writer](adr/0005-verified-backups.md) reads each source once and
then rereads the staged ZIP with a reusable 1 MiB verification buffer.
Metadata grows with entry count. Measure total process memory separately.

The Windows Release harness used `407e9d3` as its base with experimental
writers, Flutter 3.50.3 and `archive` 4.7.1. Checking out that base alone
gives the previous two-pass writer. The verified writer landed in `a2259e9`
and streaming restore in `2b9ea3c`. The trials used the extracted Lands of
Evershade fixture described below. Source and output
shared a volume. Each comparison alternated five pairs of fresh processes,
excluding one warm-up per build, pausing five seconds between launches and
leaving the OS cache warm. Background activity was uncontrolled. Timing ran
from lookup through rename and stat, excluding setup, UI and catalog updates.

| Comparison | Median seconds (range) | Median peak RSS |
| --- | ---: | ---: |
| Single pass alone | 3.248 (3.210–3.371) | 98.4 MiB |
| Single pass with verification | 4.672 (4.504–4.965) | 98.5 MiB |

Verification itself took 1.252 s median. The first timed pair had identical
archive SHA-256 hashes. Restore reproduced all 680 files. A separate trial
with parallel buffers reduced the unverified median from 3.107 to 2.454 s
but raised median peak RSS from 97.6 to 258.0 MiB. These experiments predate
integration. Recheck on cold, external and network storage.

An earlier, separate comparison measured 1.563 s median for the previous
two-pass writer and 3.095 s for deferred STORE without verification. The
slower path addressed a reproduced checksum mismatch after a source edit
that preserved size and modification time. See the [integrity decision](adr/0005-verified-backups.md).
The two trials have different controls. Use the paired rows above to isolate
the cost of verification.

## Historical backup measurements, 12 December 2026

The local Lands of Evershade prototype reports used Windows Release builds
on a Ryzen 7 5700X3D (16 logical processors). The Flutter harness started from
`051741cc` with Flutter 3.47.7, Dart 3.13.5 and `archive` 4.0.9. With audio
enabled, 678 of 696 asset references resolved. The JSON and thumbnail brought
the total to 680 files and 3,167,504,810 source bytes. Source and destination
were on different drive letters.

Fresh processes ran sequentially without flushing the OS cache. Timing
covered lookup, isolate startup, progress messages and writing through archive
completion. It excluded launch, initial indexing, picker, UI and catalog
updates. There was no forced disk sync. These results predate the integrated
app's Flutter 3.50.3 pin and `archive` 4.7.1 lock.

The rows follow the local `tts-vault-prototype` reports `SELECTIVE`, `PARALLEL`,
`STORE`, `LOOKUP`, `MEMORY`, `ADAPTIVE` and `OVERLAP` in order. Each comparison
used its own control except for the first row, which reused the median from
`BENCHMARK.md`. Times are in seconds. Avoid chaining ratios.

| Change | Timed runs per variant | Median before → after | Observation |
| --- | ---: | ---: | --- |
| Deflate all → compress only OBJ and JSON | 3 | 91.909 → 12.873 | Archive grew from 3,045,486,943 to 3,157,245,336 bytes |
| Parallelize selective preparation | 3 | 13.003 → 6.331 | Median peak working set rose from 109 to 419 MiB |
| Parallel selective → STORE all | 3 | 6.903 → 6.616 | Archive grew to 3,167,708,252 bytes |
| Reuse valid indexed paths | 3 | 6.668 → 5.228 | Lookup fell from 1.442 to 0.038 s with 678 hits and one fallback scan |
| Full batches → streaming CRC and reusable buffer | 3 | 5.259 → 4.974 | Spaced repeat, median peak fell from 419.7 to 110.4 MiB |
| Six fixed workers → adaptive | 4 | 4.926 → 4.466 | 11 of 15 batches used eight workers |
| Overlap checksums with ordered writes | 4 | 4.419 → 3.909 | Median peak went from 108.9 to 107.8 MiB |

Reducing the full-buffer batch budget from 256 to 64 MiB cut median peak
from 420.7 to 214.9 MiB but raised median time from 4.976 to 9.561 s.
Streaming addressed memory without that penalty. Treat small time differences
cautiously. The first unspaced streaming comparison had control times ranging
from 4.904 to 17.562 s. The earlier Rust prototype took 16.124 s median
using parallel Deflate and indexed paths. Different algorithms prevent a
language comparison. The original cross-language check also normalized
`AssetBundles` and `Assetbundles` when comparing paths. The Flutter results
ended the port investigation.

The final trial excluded one warm-up per build, alternated order across four
pairs and paused five seconds before each process. Windows process working
set was sampled every 100 ms. Control runs took 4.522, 4.561, 4.280 and
4.315 s. Overlapped runs took 3.991, 3.753, 4.028 and 3.826 s. All ten
archives matched reference entry order, paths, sizes, methods and CRCs.
The first timed pair had identical archive SHA-256 hashes. The candidate
also passed per-entry SHA-256 comparison and Dart readback. No live restore
was performed.

## Result template

| Revision and mode | Fixture and cache state | Runs in ms | Median and range | Peak memory | Output checks |
| --- | --- | --- | --- | --- | --- |
| Baseline | | | | | |
| Candidate | | | | | |

Attach the reproduction procedure and explain trade-offs. Keep large traces,
fixture archives and machine-specific logs out of Git. See [testing](testing.md)
for the behavioral checks that accompany a performance change.
