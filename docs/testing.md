# Testing TTS Mod Vault

Complete [setup](../CONTRIBUTING.md) once and repeat dependency resolution
when the SDK or dependency files change. Run from the repository root.

```sh
dart analyze lib test
flutter test --no-pub
git diff --check
```

On Windows, Flutter can invoke the Visual C++ compiler before it prints
the first test name, even with `--no-pub`. If startup fails there, check
the Windows toolchain in `flutter doctor -v` and the first compiler error.

For a quick edit cycle, run one affected test file first, for example
`flutter test --no-pub test/backups/backup_catalog_test.dart`.
For an intermittent failure use `--reporter expanded` and capture the first
failure with its stack. Recheck the full suite after the fix.

## Choose a test by the behavior at risk

| Change | Start with | What to exercise |
| --- | --- | --- |
| Scan, filtering or identity | [Library identity](../test/library/library_identity_test.dart) | Equal stems, changed length with unchanged time, partial load and retry |
| Stored asset URLs | [URL cache](../test/library/url_cache_test.dart) | Changed, damaged and removed definitions after a restart, a damaged file, and loading while the file is in use |
| Hidden entries, renaming or changed URLs | [Hidden entries](../test/library/hidden_entries_test.dart), [URL changes](../test/library/url_changes_test.dart) | Saved Objects that are off, excluded folders, new and unreadable files, quotes in names, old Steam links, shared files and names that are taken |
| Preferences or migration | [Audio storage](../test/storage/storage_audio_test.dart), [audio behavior](../test/library/mod_audio_test.dart), [settings](../test/settings/settings_test.dart), [numbers](../test/settings/settings_numbers_test.dart) | Restart, exclusion, reset to global, failed writes, limits of numbers, quick clicks, selection and immediate refresh |
| Archive creation or import | [Writer](../test/backups/backup_writer_test.dart), [restore](../test/backups/restore_test.dart) | Verify before replacement, round trip all entry kinds, conflicts, other games with the same file name, failed writes |
| Catalog or matching | [Backup catalog](../test/backups/backup_catalog_test.dart), [count cache](../test/backups/backup_cache_test.dart) | Parent folders beyond 260 characters, original Unicode paths after rescans, a damaged cache, forced names, ties, linked folders and files, rename collisions, fallback and ambiguous destinations |
| Download or multi-entry operation | [Cancellation](../test/downloads/download_cancellation_test.dart), [failures](../test/downloads/download_failures_test.dart), [end of a download](../test/downloads/download_end_test.dart), [rules](../test/downloads/download_rules_test.dart), [transfers](../test/downloads/transfer_test.dart), [bulk results](../test/bulk_actions/bulk_results_test.dart), [unexpected errors](../test/bulk_actions/bulk_failure_test.dart) | First probe, busy state, web pages and empty files, lost connections, files that change before a download continues, server errors in URL checks, equal file names, partial results, skipped later steps, the last line together with the end of the progress bar, counts of other entries |
| Existing backups in bulk or single backups | [Bulk backup](../test/bulk_actions/bulk_backup_test.dart), [names of earlier versions](../test/backups/earlier_names_test.dart), [single backup dialog](../test/backups/single_backup_dialog_test.dart) | Files the catalog lacks, changed or removed files, equal names, backups that could belong to another entry, files that several entries share, each option with cleanup |
| Backups section | [Section](../test/backups/backups_section_test.dart), [contents](../test/backups/backup_contents_test.dart) | Search and selection when switching, no backup folder, damaged archives, links to and from mods, several at once, newer files, both confirmations |
| Asset removal or Workshop replacement | [Deletion](../test/assets/delete_assets_test.dart), [Workshop](../test/workshop/workshop_test.dart) | Missing ownership, shared files, collisions, failed and interrupted replacement, Cancel and busy state |
| Page layout | [Asset view and scrollbars](../test/library/asset_view_split_test.dart), [grid](../test/library/grid_badge_test.dart), [view and sizes](../test/library/view_button_test.dart) | Scrollbars beside the items, the three sizes, both drag limits, small windows, the saved share, the top row when the columns change |
| Log | [Actions](../test/logging/log_test.dart), [files](../test/logging/log_file_test.dart), [panel](../test/logging/log_panel_test.dart) | One line per failure, totals of bulk actions, five files below their limit, failed writes, unseen problems, going to a filtered entry |
| Desktop UI and previews | [Pickers](../test/shared/desktop_picker_test.dart), [covers](../test/shared/grid_cover_test.dart), [PDF](../test/assets/pdf_thumbnail_test.dart) | Dismissal, decode sizing, replaced covers, corrupt input recovery and failed PDF setup |

## Dependency upgrade checks

Use the [upgrade sequence](dependency-upgrades.md) and disposable fixtures.
Record each OS and build mode separately. A passing widget test cannot
verify native dialogs or library loading in a packaged release.

- **Hive CE.** Create a fixture with the previous build in an isolated profile,
  close Hive and keep an untouched copy. Open a duplicate with the candidate,
  restart, clear the Vault cache and restart again. In [storage](../lib/src/storage/storage.dart),
  `AppData` holds settings, paths and audio choices. `ModMetadataV2` had
  the URL checks of earlier versions, which are deleted at the start. `ModUrls` and `ModUrlsV2` are only for earlier versions,
  until the Vault cache is cleared. `ModUrlsV4` is for
  [UrlCache](../lib/src/library/loading/url_cache.dart), which can always be made again. Check the separate integer
  [BackupCache](../lib/src/backups/catalog/backup_cache.dart) against a rescan.
  Include legacy `ModMetadata`, duplicate stems and an interrupted migration.
  Verify that retry preserves newer [entry preferences](adr/0001-entry-preferences.md).
  For the [data folder](adr/0006-data-folder.md) start with a home folder of its
  own that has the files of 2.1 in its documents. Try it with the earlier version
  open, a second copy of the app and documents on a missing drive. `main.dart` alone sets
  the real place, so tests and benchmarks with their own `main` can't reach it.
- **Riverpod.** Run the library identity test with a populated library and
  check the reload after removing a folder's last entry. Inspect the returned
  async error and stack before diagnosing an empty list. Exercise cancellation
  during a transfer and disposal while saving the default backup folder.
- **Desktop integration.** Cold-launch the packaged app outside the IDE.
  On Windows verify the release opens maximized and paints the directory
  picker or library without touching the window. Repeat from the release
  directory with `Start-Process .\tts_mod_vault.exe -WindowStyle Normal`
  to check the launcher override. Restore and verify the
  window is centered in the primary monitor's work area, excluding the
  taskbar. On each desktop platform, resize the restored window below
  854 × 480. In the directory picker, switch between shared and separate
  folders and scroll to reach every button. The [directory picker tests](../test/app/select_directories_widget_test.dart)
  check button reachability at 280 × 180. The splash page test selects a
  missing Saves folder through a fake picker, checks that Load becomes
  enabled, and verifies both long paths render through their final characters.
  It checks centering after resizing back to 1280 × 900, then shrinks the
  window and scrolls to Load to verify navigation. Maximize or zoom again
  and check focus and rendering. The
  [picker tests](../test/shared/desktop_picker_test.dart) fake folder selection.
  In native dialogs check initial folder, parent locking on Windows and Linux,
  cancellation, JSON and optional PNG selection, and multiple `.ttsmod` files.
  The [picker adapter](../lib/src/shared/platform/desktop_picker.dart) converts
  file URIs with `toFilePath()`, rejects other schemes and returns an empty
  list on multi-select cancellation. Try spaces, Unicode, `%` and `#`.
  Check [opening a local file via a file URI](../lib/src/shared/platform/files.dart) and
  [launching an external URL with url_launcher](../lib/src/shared/platform/url_launcher.dart)
  separately. The [file URI test](../test/shared/open_file_test.dart) checks
  escaping. Verify the default application opens the intended file on each
  desktop. Preview a corrupt PDF followed by a valid one.
- **Release versions.** Compare the window title with Flutter's `appBuildName`
  in [Help](../lib/src/app/help/help_dialog.dart). The [release tests](../test/app/release_check_test.dart)
  use controlled GitHub responses. Check that `2.2.0-dev` offers `v2.2.0`,
  numeric prerelease identifiers sort numerically, and build metadata alone
  never triggers an update. Reject leading zeros in numeric version and
  prerelease components but allow them in build metadata such as `+001`.
  The download link must preserve the original tag.
  Malformed versions and failed requests still produce no update prompt.
  The [startup widget tests](../test/app/select_directories_widget_test.dart)
  hold the lookup open through navigation and folder selection. Check that
  Help can retry a failed lookup and a pending check produces only one prompt.

## Backup and restore regression checklist

The [writer tests](../test/backups/backup_writer_test.dart) cover separate
write and verification progress, deferred STORE, empty and multi-chunk files,
payload corruption, truncation, changed names, staging cleanup and retry.
The [restore tests](../test/backups/restore_test.dart) cover mixed Deflate
and STORE payloads, empty files, late CRC failures and conflict dialog errors.
Use disposable fixtures for these additional checks when changing
the [creation pipeline](architecture.md).

- Compare valid indexed paths with stale, newly downloaded and missing files.
  Include Steam aliases, prefix collisions, duplicate extensions, links and
  partial downloads. Distinguish a valid cached hit from an ambiguous rescan.
  Check warnings, deduplication and the asset-only count, including zero assets.
- Exercise many small files, a large file and ZIP64 archives. Confirm both
  single and bulk backups show verification before success. Reopen the ZIP
  independently and compare names, STORE method, sizes, CRCs and payload hashes
  against the sources. Restore both new and legacy Deflate fixtures. Check
  asset bundle directory casing on a case-sensitive filesystem.
- Start with a known backup. Remove or resize a scheduled source, change its
  modification time or inject a write or close failure. Before replacement,
  require the old target to remain byte-identical with no catalog update or
  asset deletion. Check staging cleanup and a successful retry. Separately
  probe same-size edits with preserved timestamps and failures after rename.
- Exercise [post-backup deletion](../test/assets/delete_assets_test.dart) with
  created, failed, cancelled and deliberately skipped outcomes. Include an
  empty archived path set and an asset omitted from a successful archive.
  Check both shared ownership and the user's selected deletion policy.
- Simulate a source read error partway through a large PDF. Windows error 23
  (CRC) occurred during a source read in a real backup, before ZIP verification.
  Confirm the old backup survives, cleanup skips the source assets and a retry
  succeeds with a readable replacement. Use a disposable fixture.
- For large restores, compare paths and hashes with the source archive and
  record peak process memory. Check that a corrupt primary JSON stops all
  writes, while an asset failure preserves its old file and lets later assets
  restore. Confirm the archive can be moved after cancellation or failure.

## Write one regression at a time

1. Drive the interface its caller uses. Show a failure for the intended
   reason before the fix. For a behavior-preserving refactor, start with a
   passing characterization test.
2. For filesystem work create a fresh `Directory.systemTemp.createTemp` tree.
   Configure every relevant root there, including Hive. In provider tests
   use a fresh `ProviderContainer` and initialize storage and the backup
   cache when required. Follow the settings fixture linked above.
3. Register teardown immediately. Release blocked requests, dispose providers,
   close Hive and remove only the fixture you created. Use controlled Dio
   requests and completers for cancellation ordering. For GitHub and Steam,
   attach the [fixture adapter](../test/support/fixture_adapter.dart) to
   the container's Dio client to exercise request encoding, status handling
   and binary decoding without contacting a server. Avoid live services
   and sleeps that depend on machine speed.
4. Check the returned outcome, persisted files and caller-visible state.
   For a failed operation, check preserved data, released busy flags and retry.
   Exercise dialogs or selection with widget tests when user choice matters.

## Manual checks for affected workflows

Use disposable data in a separate OS profile. Inspect configured paths before
any writes. Build a small library containing two entries that share an asset,
a save, a saved object and a backup folder.

- Cancel a single download before backup and try each confirmation choice.
  Cancel a bulk run and check that later backup and cleanup steps stop.
- Delete the newest of two matching archives. Check the library action target,
  status and backup view before and after reload.
- Save and reset ignored folders and Saved Objects visibility. Check selection
  immediately. Clear Vault cache, restart and verify the audio override.
- For native or plugin changes run the [desktop checks](#dependency-upgrade-checks)
  on each affected OS. Report separately what was automated, manual or untested.
