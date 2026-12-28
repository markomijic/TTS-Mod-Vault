# Thumbnail checks and grid title blur on Windows

At `4eb15e7`, [Mods](../lib/src/library/ui/grid/mods_grid_card.dart)
and [Backups](../lib/src/backups/ui/grid/backups_grid_card.dart) check
cover existence synchronously when a card first sees a path. Each card
memoizes the answer until the path changes or the card is recreated.
The [title overlay](../lib/src/shared/widgets/grid_card_style.dart) blurs
the pixels behind the text. Mods normally starts with titles off.

## Method

Use the [Windows profile instructions](../benchmark/README.md#grid-cost-comparison)
to reproduce the [recorded samples](../benchmark/grid-costs.jsonl).
Each workload starts a fresh hidden Windows Flutter profile process.
The view is 2560 × 1351 physical pixels at 125% scaling and 144 Hz.
The grid uses two thirds of the width. All runs enable titles, use
4,220 synthetic entries and reuse 128 local paths to the bundled icon.
The backup workload supplies already matched archives to the real filtering,
sorting, search and grid widgets. It excludes archive I/O and matching.
The two grids have different labels, badges and order. Compare variants
within each grid.

- Base keeps both operations.
- No check assumes all fixture files exist. It skips only the card's
  existence check, leaving image loading and decoding in place.
- No blur disables the shared title filter only. The title, translucent
  background and badge behavior remain. The pixels intentionally differ.

After two warm-up search/clear pairs, each process measures 12 pairs
including the debounce. Each search for Azure returns 547 entries and
clearing restores all 4,220. Then the grid moves 12,000 logical pixels
down and back over three seconds each way. Scroll statistics pool frames
from both directions, excluding the settling period. Each variant is a
separate process in fixed order. Frame counts vary with throughput.

## Results

Times in milliseconds. Build p95 uses the nearest rank. Raster and
search-to-raster-finish times are medians. Overruns count frames where
either build or raster exceeded one display interval, not dropped frames.

| Grid | Probe | Frames | Build p95 | Raster | Over 144 Hz interval | Over 60 Hz interval | Search | Clear | Peak RSS MiB |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Mods | Base | 701 | 2.883 | 7.776 | 490 | 2 | 210.865 | 205.202 | 411.96 |
| Mods | No check | 733 | 1.672 | 7.449 | 438 | 1 | 199.800 | 197.032 | 388.31 |
| Mods | No blur | 858 | 2.182 | 2.578 | 4 | 0 | 191.360 | 189.073 | 373.48 |
| Backups | Base | 639 | 3.724 | 9.044 | 543 | 4 | 176.994 | 177.165 | 351.75 |
| Backups | No check | 657 | 2.727 | 9.062 | 542 | 0 | 170.865 | 173.393 | 416.85 |
| Backups | No blur | 860 | 2.765 | 3.037 | 0 | 0 | 169.894 | 172.984 | 353.00 |

Disabling title blur reduced median raster time by 66.85% on Mods and
66.42% on Backups. Bypassing the filesystem check reduced p95 build time
by 42.00% and 26.77% respectively. Median raster time changed by −4.21%
and +0.20% in that comparison. These are whole-frame differences, not
timings of individual calls. Peak RSS increased on Backups by 65.10 MiB
without checks and 1.25 MiB without blur. A single process per case cannot
establish repeatability or explain memory differences.

Prioritize testing a temporary pause of title blur during motion, including
legibility and the frame that restores blur. This probe disables blur even
at rest. Its search timings do not predict a scroll-only change. Keep
existence checks until testing alternatives with missing, replaced and
distinct covers. Hot local paths cannot represent network or cold storage.
