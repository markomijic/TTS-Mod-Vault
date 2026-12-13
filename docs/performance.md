# Measuring TTS Mod Vault performance

Use this protocol to compare a baseline and a candidate. The repository
does not establish a speedup or a budget from these instructions. Retain
timings only with enough context to reproduce them.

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
| Backup | Accepted destination through closed archive, replacement and catalog update | Many small files, large files, stale index, existing target | Reopen, verify contents, restore, compare counts and warnings, preserve previous target on failure |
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

## Result template

| Revision and mode | Fixture and cache state | Runs in ms | Median and range | Peak memory | Output checks |
| --- | --- | --- | --- | --- | --- |
| Baseline | | | | | |
| Candidate | | | | | |

Attach the reproduction procedure and explain trade-offs. Keep large traces,
fixture archives and machine-specific logs out of Git. See [testing](testing.md)
for the behavioral checks that accompany a performance change.
