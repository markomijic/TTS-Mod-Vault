# Measuring TTS Mod Vault performance

Use this protocol to compare a baseline and a candidate. Historical measurements
apply only to the recorded fixture and builds. They set no performance budget.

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
| Download | Start through settled requests and published result | Fixed local responses, concurrency, retries, cancellation during a probe | Compare bytes, skipped and failed items, time to idle and subsequent steps |
| Library refresh | `loadModsData` through published result, then time to first usable list separately | Cold and warm Vault caches, changed JSON, shared assets, nested folders, backup count cache | Compare entry identities, counts, statuses, skipped files, warnings and selection |

For **backups**, time [source lookup](../lib/src/backups/creation/backup_lookup.dart)
separately from [writing](../lib/src/backups/creation/backup_writer.dart).
Lookup reuses valid paths and rescans affected directories. The writer overlaps
checksum work with output and bounds batch size and worker count. Include
isolate startup, progress traffic and final close in end-to-end measurements.
Overlapping stage times cannot simply be summed. Verify both throughput and
memory before tuning worker limits.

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
opens by path, serializes first-page renders at 36 DPI and encodes PNG.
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

## Backup writer limits

The [STORE writer](adr/0003-streaming-backups.md) schedules up to 96 files
or 256 MiB of input per batch. A larger file streams alone. This budget
controls scheduling. Each checksum isolate reuses 512 KiB and the writer
reuses 1 MiB for whole-file input streams, delegating other streams to
`archive`. Total process memory also includes metadata, isolates and runtime.

Worker count is the smallest of file count, input bytes divided by 16 MiB
rounded up, half the logical processors rounded up, and 12, with a minimum
of one. Assign the largest files first to the lightest group. Start one
isolate per nonempty group. Drain the last batch before closing and wait for
outstanding workers on write failure.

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

**Open questions.** Remeasure the integrated Release build including catalog
publication. Two reads may contend on cold or shared storage. Compare fixed
eight workers with adaptive scheduling on other CPUs and recheck buffer reuse
against the locked encoder before attributing gains to either choice.

## Result template

| Revision and mode | Fixture and cache state | Runs in ms | Median and range | Peak memory | Output checks |
| --- | --- | --- | --- | --- | --- |
| Baseline | | | | | |
| Candidate | | | | | |

Attach the reproduction procedure and explain trade-offs. Keep large traces,
fixture archives and machine-specific logs out of Git. See [testing](testing.md)
for the behavioral checks that accompany a performance change.
