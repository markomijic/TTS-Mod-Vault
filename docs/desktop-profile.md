# Windows desktop profile for dev3

This historical baseline predates the unified library. See the
[faster-load measurements](grid-scroll.md) for the updated grid.

This is a baseline for [the Mods search and scrolling workload](../benchmark/README.md#windows-desktop-ui-profile).
[Raw samples](../benchmark/desktop.jsonl) cover the production Search field,
filteredModsProvider, ModsGrid and ModsList. No application behavior changed.

## Scope

- Windows 11 Pro, Ryzen 7 5700X3D, 32 GiB RAM, SSD, Flutter 3.50.3,
  Dart 3.14.3, profile AOT, application at bd3ee70 with its installed
  package configuration. One fresh hidden process per scenario. The Flutter
  view reported 2560 × 1351 physical pixels, 125% scaling and 144 Hz.
  The library uses two thirds of the width. The shell, details pane,
  startup, downloads, real file indexing and backup catalog are excluded.
- Deterministic [search fixtures](../benchmark/search.dart) use 4,220
  duplicate-heavy or 50,000 mixed entries with empty asset lists. Compare
  no covers with 128 local paths reusing one bundled PNG. The paths repeat
  by entry ID, so sorting affects the number of unique images in view.
  File contents, cache locality and disk access differ from real collections.
- Replace the field via EditableTextState with Azure (547 or 5,795 matches),
  then erase via text input. Each edit waits for publication and the result
  frame. Two warm-up pairs precede 12 measured pairs. Publication includes
  the 150 ms debounce. Match the first results build to FrameTiming by frame
  number and subtract the edit wall time from rasterFinishWallTime. This
  excludes OS keyboard delivery, physical presentation and waiting for
  asynchronous images. Erasing text differs from pressing the immediate X.
- Animate 12,000 logical pixels down over three seconds and back over three.
  Record Flutter build and raster durations separately. A slow stage means
  either exceeds the specified interval. Counts describe rendered frames,
  not measured display drops. Directions have different image cache histories.
- Record Windows resident memory and process high-water mark before each
  VM service request. Request GC via getAllocationProfile for Dart heap
  samples. Image cache byte estimates may include GPU resources and must
  not be added to RSS. The profiling service and harness consume memory.
  Clear timing records between measured phases. After teardown, detach
  timing collection, replace the widget tree, dispose the container and
  controller, clear the image cache and wait one second.
- This exploratory run samples eight workloads once each. Repeated edits
  characterize within-process variation. The nearest-rank p95 of 12 edits
  is the maximum. Process peaks, scroll passes and heap snapshots need
  repeated runs before making optimization claims.

## Edit latency

Median / p95 in ms. Publication pools both edit types.

| Scenario | Publish | Azure to raster end | Erase to raster end |
|---|---:|---:|---:|
| 4220 grid blank | 151.637 / 152.135 | 185.598 / 193.838 | 180.604 / 185.657 |
| 4220 grid covers | 151.723 / 152.333 | 186.449 / 193.506 | 185.874 / 188.195 |
| 4220 list blank | 151.527 / 152.375 | 163.321 / 164.156 | 161.706 / 162.990 |
| 4220 list covers | 151.559 / 152.620 | 163.907 / 165.122 | 162.113 / 163.927 |
| 50000 grid blank | 151.580 / 152.410 | 173.286 / 176.333 | 170.264 / 174.784 |
| 50000 grid covers | 151.530 / 152.375 | 173.486 / 177.438 | 168.643 / 175.374 |
| 50000 list blank | 151.439 / 152.294 | 162.786 / 168.712 | 161.052 / 163.366 |
| 50000 list covers | 151.308 / 151.924 | 168.849 / 171.557 | 163.132 / 169.257 |

## Scroll frames

Median / p95 in ms over both directions, 6,619 frames in total. Last two columns count slow stages per frame.

| Scenario | Frames | Build | Raster | Over 16.67 ms | Over 6.94 ms |
|---|---:|---:|---:|---:|---:|
| 4220 grid blank | 781 | 0.231 / 1.148 | 6.807 / 10.737 | 2 | 371 |
| 4220 grid covers | 835 | 0.234 / 1.879 | 5.958 / 9.333 | 0 | 279 |
| 4220 list blank | 859 | 0.216 / 0.471 | 1.884 / 2.350 | 0 | 0 |
| 4220 list covers | 859 | 0.229 / 0.581 | 1.901 / 2.424 | 0 | 0 |
| 50000 grid blank | 728 | 0.243 / 1.670 | 7.401 / 12.095 | 1 | 445 |
| 50000 grid covers | 828 | 0.231 / 1.976 | 6.253 / 10.015 | 0 | 308 |
| 50000 list blank | 864 | 0.206 / 0.448 | 1.672 / 2.086 | 0 | 0 |
| 50000 list covers | 865 | 0.238 / 0.682 | 2.046 / 2.553 | 0 | 0 |

## Memory in MiB

Heap columns run from loaded through disposed. Return follows the upward scroll. Peaks are maxima sampled across the run.

| Scenario | Loaded | Ready | Searched | Return | Disposed | Return RSS | Peak RSS | Peak image cache |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 4220 grid blank | 14.19 | 17.09 | 17.12 | 17.14 | 16.77 | 205.43 | 234.82 | 0.00 |
| 4220 grid covers | 14.32 | 17.30 | 17.38 | 17.41 | 16.92 | 191.30 | 384.41 | 87.00 |
| 4220 list blank | 14.19 | 16.39 | 16.42 | 16.43 | 16.18 | 154.45 | 184.98 | 0.00 |
| 4220 list covers | 14.32 | 16.47 | 16.52 | 16.55 | 16.24 | 174.83 | 297.69 | 1.46 |
| 50000 grid blank | 37.32 | 43.88 | 43.93 | 43.92 | 43.49 | 224.90 | 260.27 | 0.00 |
| 50000 grid covers | 38.85 | 45.46 | 45.53 | 45.52 | 45.03 | 209.66 | 309.79 | 32.00 |
| 50000 list blank | 37.32 | 43.06 | 43.09 | 43.09 | 42.81 | 179.49 | 214.92 | 0.00 |
| 50000 list covers | 38.85 | 44.53 | 44.58 | 44.58 | 44.26 | 184.34 | 286.92 | 0.76 |

## Interpretation and next experiments

- For 192 edits, median publication was within 2 ms of the 150 ms setting
  in every scenario. Keep dev3 timing. These measurements do not compare
  other delays or simulate typing bursts.
- Grid rasterization is the first place to investigate. In the grid, 1,403
  of 3,172 scroll frames exceeded a 144 Hz interval in at least one stage,
  versus zero of 3,447 list frames. Only three grid frames exceeded the
  60 Hz interval. Build p95 stayed under 2 ms. Grid cost persisted without
  covers, where fallback text also changes painting. Isolate the clipped
  badge BackdropFilter in [ModsGridCard](../lib/src/library/ui/grid/mods_grid_card.dart)
  in an A/B profile before changing visuals. The default card title blur
  is off. Check screenshot parity, then repeat on a visible desktop.
- Covers increased process peaks in each matched pair. The highest was
  384.41 MiB in the smaller grid with covers, falling to 191.30 MiB at
  return. The larger grid had a smaller sampled image cache. Do not
  extrapolate memory from entry count alone. Test unique realistic covers
  and decode concurrency before changing cache limits.
- Post-GC heap moved by less than 0.2 MiB between ready and return in all
  scenarios, but after disposal it remained above the roughly 12 MiB empty
  baseline and scaled with library size. One teardown cannot establish a
  leak or identify owners. Repeat mount/dispose cycles in one process and
  inspect retaining paths for fixture, provider and widget references.
