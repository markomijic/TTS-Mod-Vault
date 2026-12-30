# Scrolling the faster-load library grid

The [library page](../lib/src/library/ui/mods_page.dart) switches between
ModsColumn and BackupsColumn. Mods, saves and saved objects use the
[Mods grid](../lib/src/library/ui/grid/mods_grid.dart). During movement,
the grid pauses the blur behind each upper-right badge. Its background,
count, audio and backup indicators remain visible. The original filter
returns after 120 ms without movement, spanning individual wheel events.

The grid listens to the existing reveal controller. A jump to a selected
entry and a wheel gesture both move that controller. Cards entering the
viewport read the current blur setting. Removing the grid removes its
listener and cancels its timer. [Widget tests](../test/library/grid_badge_test.dart)
cover wheel ticks, disposal, title blur and jumping to a save.

The [Backups grid](../lib/src/backups/ui/grid/backups_grid_card.dart)
uses a blur behind the filename, outside the count badge affected here.
Both title filters and all list views are unchanged. The earlier experiments
on main rejected grouping badge filters because later cards lost blur on
high-contrast covers. The grid keeps separate filters at rest.

## Windows profile

The [baseline](../benchmark/grid-before.jsonl) uses faster-load application
code at 2a71e91. The [candidate](../benchmark/grid-after.jsonl) adds the
badge change. Both runs use the same [harness](../benchmark/desktop.dart)
adapted to drive the vertical scroll position owned by each view. Follow
the [desktop instructions](../benchmark/README.md#windows-desktop-ui-profile)
and run the summary script on each file. The older dev3 samples are separate.

Each run starts one hidden Flutter profile process per workload on the
same Windows machine. The view reports 2560 × 1351 physical pixels,
125% scaling and 144 Hz. The synthetic Mods grid or list fills two thirds
of the width. The selector, details, log and Backups section are excluded.
The 4,220-entry library has repeated titles, the 50,000-entry one mixed
titles. Covers use 128 local paths to one icon. Each process performs two
warm-up and 12 measured search/erase pairs, then scrolls 12,000 logical
pixels down and back over three seconds per direction.

Scroll statistics pool both directions. Times are milliseconds, p95 uses
nearest rank and percentages use unrounded medians. The frame counts vary
because duration is fixed. The last two columns count frames with build or
raster time above 1/144 second. They measure stage timings, not displayed
frame drops. The subsequent blur restoration frame is outside that window.

| Scenario | Frames | Raster median | Change | Raster p95 | Over before | Over after |
|---|---:|---:|---:|---:|---:|---:|
| 4220 grid blank | 852 → 871 | 5.3635 → 1.9670 | -63.33% | 9.393 → 2.320 | 274 | 2 |
| 4220 grid covers | 865 → 881 | 4.6110 → 1.3980 | -69.68% | 8.465 → 1.875 | 150 | 0 |
| 4220 list blank | 871 → 879 | 1.4570 → 1.4700 | +0.89% | 1.671 → 1.687 | 0 | 0 |
| 4220 list covers | 867 → 880 | 1.5440 → 1.5175 | -1.72% | 1.763 → 1.750 | 0 | 0 |
| 50000 grid blank | 850 → 869 | 5.2440 → 1.9970 | -61.92% | 9.176 → 2.211 | 256 | 1 |
| 50000 grid covers | 859 → 879 | 4.4070 → 1.5360 | -65.15% | 7.833 → 1.718 | 170 | 1 |
| 50000 list blank | 859 → 877 | 1.4490 → 1.4460 | -0.21% | 1.633 → 1.607 | 0 | 0 |
| 50000 list covers | 862 → 874 | 1.5740 → 1.5770 | +0.19% | 1.750 → 1.752 | 0 | 0 |

## Other measurements

Build p95 during scrolling, median edit-to-raster time for the Azure query
(12 measured edits) and process peak resident memory in MiB follow.

| Scenario | Build p95 | Search median | Peak RSS |
|---|---:|---:|---:|
| 4220 grid blank | 0.926 → 0.906 | 183.4635 → 182.1200 | 235.03 → 211.40 |
| 4220 grid covers | 1.676 → 1.641 | 183.2990 → 187.2380 | 332.73 → 365.73 |
| 4220 list blank | 0.396 → 0.377 | 162.5000 → 162.8390 | 187.56 → 188.16 |
| 4220 list covers | 0.536 → 0.516 | 163.3825 → 163.7645 | 274.88 → 288.85 |
| 50000 grid blank | 1.206 → 1.159 | 167.2540 → 170.7150 | 271.13 → 242.44 |
| 50000 grid covers | 1.686 → 1.646 | 169.2550 → 170.0945 | 325.58 → 316.01 |
| 50000 list blank | 0.405 → 0.401 | 160.4660 → 161.4380 | 219.82 → 222.98 |
| 50000 list covers | 0.537 → 0.536 | 163.0770 → 164.9730 | 300.69 → 288.45 |

## Interpretation

- Grid raster medians fell 61.92–69.68%. Across the four grid scenarios,
  850 of 3,426 frames exceeded the 144 Hz interval before and 4 of 3,500
  after. Neither run had a grid stage over 1/60 second. The unchanged
  list stayed within the 144 Hz interval in both runs.
- The largest grid search increase was 3.939 ms for 4,220 entries with
  covers. In the same case peak process memory rose from 332.73 to
  365.73 MiB. The other three grid peaks fell. The unchanged list also
  varied. One process per scenario cannot establish a memory or search
  regression. Repeat with distinct covers before tuning cache behavior.
- These results describe sustained programmatic scrolling in the hidden
  profile window. Wheel events and reveal jumps are covered by widget tests.
  A visible desktop check is still needed to judge the transition at rest.
