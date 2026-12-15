# Library and storage assessment

Source review at a9e4ffc. Locations below are relative to lib/src. Severity reflects exposure at scale. Operation counts follow from the code. They are neither physical disk transactions nor measured time savings. Use the accompanying baseline for elapsed times.

## High · Warm refresh still opens every definition · Moderate refactor

library/loading/library_loader.dart:35–92,260–314 enumerates roots concurrently then waits for headers before looking up revisions. library/loading/library_isolates.dart:466–488,530–612 probes preview paths, stats each definition and reads metadata in groups of ten lines. A single-line JSON or a missing date can force a read to EOF. A short metadata read can still pull extra buffered bytes. On misses, lines 147–186 read the file again and extract URLs by pattern matching. Charging that work to a full JSON object decoder would misdiagnose this path.

storage/storage.dart:122–144 validates a revision including modified time, size **and embedded date**, then copies hit maps. Even a perfect hit rate keeps header reads and eager asset reconstruction. At 10,000 readable entries expect 10,000 header streams per full refresh. Benchmark identical files pretty printed, minified and missing dates separately.

First experiment with early metadata termination for long lines using a streaming parser with the existing extraction fallback. For cold misses compare extracting both metadata and URLs in one worker pass where absence from the URL box is already known. Expected benefit depends on JSON layout and miss fraction. Avoid retaining all bodies between phases. High correctness risk if permissive parsing changes or an incomplete stream masquerades as a valid header. Skipping header reads solely by size and mtime weakens existing invalidation on all platforms. Keep probing previews independently.

## Medium · Duplicate size lookup · Quick win

library/loading/library_isolates.dart:540–545 already uses stat size for revision. Lines 744–807 query length again for scheduling in waves of 100, even on hits. library/loading/library_loader.dart:96–98 dispatches this pass to a separate isolate. Carry size explicitly on InitialMod (library/mod.dart:154). This removes one length request per successfully collected header on a stable tree, 10,000 in the largest all-success case, at the cost of one integer per header. Test batching locally against retaining the worker. Low implementation effort, medium race risk. Keep zero-size and all-empty fallback behavior under test. Exercise deletion, truncation and replacement between phases, make incomplete scans explicit and prevent pruning on uncertain input. Timing depends on filesystem metadata caching and Windows file filters.

## Medium · Concurrent worker inputs and eager output · Moderate refactor

library/loading/library_loader.dart:104–166,321–349 distributes contiguous groups by batch count, drops empty workers and partitions URL hits. Every active worker still receives all five availability maps. The 50 MiB target and 100-entry cap apply to batches, **not** to peak process memory. A minimum of five can exceed the target. Workers iterate files serially within their assignments. library/loading/library_isolates.dart:304–364 builds per-entry lists and Asset objects even for shared URLs. The UI isolate merges results, holds pending writes and constructs additional Mod wrappers at library/loading/library_loader.dart:168–232. Wrappers reuse asset lists. Do not count those as deep copies.

Compare caps of 2, 4 and 8 against the default processor count minus two (minimum two) on large asset inventories. Fewer concurrent mutable map transfers may reduce transient memory and GC at the cost of throughput. Record per-worker time before changing distribution. Weighting by file size alone can mislead on hits. Preserve ordering, audio overrides and error attribution. Low risk for a cap, higher for repartitioning. Repeat on low-core machines and different storage devices. No evidence here of a leak or of a specific retained-byte share.

assets/asset_index.dart:26–43,114–135 scans by type concurrently but collects a complete File list before folding it into a map. **Low · Quick win** if allocation traces implicate the list. Stream directly in enumeration order to remove the temporary list, retaining the same collision behavior and errors. Low risk, potentially more asynchronous iteration overhead.

## Medium · Incremental updates can touch the whole library · Moderate refactor

library/library.dart:543–575,625–665 copies the complete URL inventory synchronously through storage/storage.dart:341–353, searches it in a worker and, on matches, passes it again for recomputation. Similar inventory reads occur at assets/deletion/delete_assets.dart:187 and downloads/download.dart:686. Test changes with zero, one and many owners. Pass only matching maps into the second worker to reduce transfer for sparse changes. This leaves the initial linear scan. Medium risk around shared stems and exclusions. A persistent reverse index is a **significant architectural change** with extra resident memory and invalidation on edits, exclusions and partial scans. Defer until repeated sparse updates dominate.

library/library.dart:275–314 isolates single-entry metadata but calls library/loading/library_isolates.dart:202–210 on the caller. File reading yields, pattern extraction then runs synchronously. **Medium · Moderate refactor** if large Workshop entries stall frames. Combine header and extraction work in the existing worker, returning URLs with metadata. Extra transfer may outweigh gains on small files. Check parity for permissive inputs, failed reads and cache publication. A direct loadLibrary benchmark cannot measure this UI stall.

## Low · Preserve existing cache safeguards · Not worth implementing a storage migration

storage/storage.dart:258–283,305–322,372–404 scans metadata for validation results and batches changed URLs before publishing revisions. library/loading/library_loader.dart:241–248 gates pruning on scan quality and Workshop presence. Stale rows may survive repeated incomplete scans by design. Measure logical box lengths and physical bytes separately over repeated add/remove/reopen cycles with complete and incomplete scans. Never infer disk reclamation from row counts. More aggressive pruning risks deleting valid information. Keep user preferences separate. No migration cost or consistency risk is justified by these observations.
