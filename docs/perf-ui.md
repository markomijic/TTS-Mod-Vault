# Desktop performance review

See the subsequent [dev3 desktop profile](desktop-profile.md) for measured
Mods search latency, scrolling frame times and memory use on Windows.
The [faster-load grid comparison](grid-scroll.md) measures pausing badge
blur on the unified library page.

Static findings at a9e4ffc with local dependency and localization edits. Paths relative to lib/src unless stated. Severity describes exposure. Timer values are configuration and impacts are hypotheses. No observed UI timings or memory samples are implied.

## Startup

**High · Moderate refactor · medium risk.** settings/settings_state.dart:53 enables update checks by default. app/startup/splash_page.dart:49–74 waits for the request and potentially a modal before checking directories. shared/dio_provider.dart:5 and app/updates/release_check.dart:30–47 specify 15 s connect and 15 s receive timeouts. Neither defines an overall deadline. A modal can wait indefinitely. Start indexing independently once directories validate and defer presenting the update until navigation settles. Keep opt-out, avoid duplicate prompts and test unmount and error paths. This can remove the request wait from library readiness at little memory cost. Simulate a delayed and failed client locally. This cannot improve first paint.

**Low · Moderate refactor · medium risk.** lib/main.dart:11–15 awaits Hive and PDF initialization serially before runApp. Windows shows the window in windows/runner/flutter_window.cpp:30–36. Measure each await before changing plugins, especially on macOS with its separate PDFium loading requirements. After first frame, storage/storage.dart:42–51 serializes three box opens then audio migration. backups/catalog/backup_cache.dart:14–18 opens a distinct box that could overlap storage initialization. Preserve migration ordering, wait for storage before settings/settings.dart:21–30, and join both branches before consumers. Overlap saves at most the shorter independent interval absent contention and can increase peak heap or slow a busy drive.

## Preview work

**Implemented — backup list thumbnails.** Run `flutter test --no-pub test/backups/backup_thumbnail_test.dart` to check decoded frame dimensions with temporary PNGs. At 2× the 64 logical pixel row cover decoded a 2048 × 2048 fixture at full size before the change and 128 × 128 afterward. At four bytes per pixel that reduces estimated frame storage from 16 MiB to 64 KiB (99.6%). The shorter edge follows display density without upscaling small originals. Wide and tall covers retain their aspect ratio, so the longer edge can still be large. Separate display sizes may retain separate cache entries. This measures frame dimensions only, excluding peak codec memory, GPU copies and scrolling time.

**Implemented — abandoned PDF thumbnails.** Tiles restart the 300 ms delay on file changes and cancel on removal. The shared renderer checks cancellation before opening, rasterizing and encoding. Native work already underway finishes and cleanup runs before the next request. Mounted offscreen tiles can still render. In a Windows Flutter test using the blank 144 × 72 point PDF from `test/assets/pdf_thumbnail_test.dart`, warm up once, then submit 50 requests for the same path and immediately abandon the first 49 before the queue runs. Across five bursts, median time to drain fell from 104.0 ms (50 PNGs) to 5.2 ms (one PNG). This synthetic case excludes scrolling and the initial tile delay. Revisiting a tile can still trigger another render.

**Implemented — bounded PDF raster size.** The 192 logical pixel tile requests its physical height, capped at 768 pixels high and 1536 wide with a common scale and a 36 DPI ceiling. That limits one four-byte raster to 4.5 MiB. On Windows, using the blank 4096 × 3072 point page from `test/assets/pdf_thumbnail_test.dart` at 1×, the raster fell from 2048 × 1536 to 256 × 192 (12 MiB to 192 KiB). Median time for the renderer call including open, PNG encoding and disposal fell from 135.3 ms to 6.5 ms over five serial calls after one warm-up. This excludes fixture creation, PNG decoding and the tile delay. Page content, PDFium internal allocations, total memory and desktop frame times were not measured.

**Medium · Moderate refactor · medium risk.** library/ui/grid/mods_grid_card.dart:47, library/ui/list/mods_list_item.dart:42, backups/ui/grid/backups_grid_card.dart:40 and backups/ui/list/backups_list_item.dart:36 use synchronous existence checks. Memoization limits repeats on mounted items. Remounts can still block builds on slow volumes. Compare first pass and return scrolling with file tracing before using asynchronous image error fallbacks. Preserve missing-file placeholders and refresh after external replacement. A stored availability flag adds little memory but can go stale.

## Interaction and retention

See the [Windows release search profile](perf-search.md) for measured provider timings and matched sort comparisons.

**Medium · Moderate refactor · medium risk.** library/ui/search.dart:63–66 now waits 150 ms after the last edit in Mods and Backups (previously 500 ms). The clear button still applies immediately. library/library_providers.dart now [reuses the sorted list across searches](search-order.md) within one snapshot, tab and filter configuration. [Query and title normalization](search-normalization.md) now avoids repeated lowercasing while preserving the original substring match and sort order. Measure retained strings and references in a desktop heap profile. library/library_providers.dart:14–55 also scans for a single selection and builds a path map for watched multi-selection (library/ui/multi_select_view.dart:30). Only retain a per-revision index if repeated selections justify it.

**Low · Not worth implementing · high retention risk.** Avoid keeping both entire pages alive solely for faster switching. app/vault.dart:49–55 uses a 400 ms AnimatedSwitcher with transient overlap. library/ui/grid/mods_grid.dart:20 and library/ui/list/mods_list.dart:15 build lazily, and cards already narrow subscriptions (grid/mods_grid_card.dart:36–43 and list/mods_list_item.dart:33–39 under library/ui). Keeping hidden pages mounted would retain listeners and image references. Temporary overlap or elevated RSS alone cannot establish leaks.

## Verification

Use an isolated desktop profile runner with synthetic directories, dedicated Hive root, mocked release client and disabled external downloads. Measure Windows native show separately from Flutter frame completion. On each OS collect FrameTiming build and raster p50/p95/p99 and frames exceeding the actual display interval during identical scroll, selection, search and page-switch sequences. A slow phase is a budget overrun, not a count of dropped presentations. Compare image cache bytes, live images, heap snapshots after GC, process private bytes and GPU usage before and after repeated idle returns. Check retaining paths for monotonic growth.
