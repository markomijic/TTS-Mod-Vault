# How TTS Mod Vault works

Use the [feature map](file-organization.md) for placement and the
[glossary](../GLOSSARY.md) for user-facing concepts. This guide describes
the current implementation. Paths in the diagram are logical operations.

## Startup and library loading

[main.dart](../lib/main.dart) runs the app inside a Riverpod `ProviderScope` and
says how to find the [data folder](adr/0006-data-folder.md). An error before that
leaves an empty window, so [PDFium](adr/0004-pdfium-loading.md) is set up with the
first PDF preview. The
[Windows](../windows/runner/win32_window.cpp), [Linux](../linux/runner/my_application.cc)
and [macOS](../macos/Runner/MainFlutterWindow.swift) runners set the versioned
title and request a maximized or zoomed window. Each platform determines
its own minimum window size. Windows creates the hidden host maximized
so Flutter renders at the
initial display size. The [first-frame callback](../windows/runner/flutter_window.cpp)
shows it maximized. If the launcher overrides the first show request with
a normal window, the runner maximizes it immediately. Hidden and minimized
launches retain their requested state.

After the first frame the [splash page](../lib/src/app/startup/splash_page.dart)
finds the [data folder](adr/0006-data-folder.md), and initializes storage, backup counts, preferences and directories in that order. It checks paths
and starts the library, navigating to the Vault on successful load.
When enabled, the [startup update check](../lib/src/app/updates/startup_update.dart)
runs alongside folder validation and loading. Only the Vault presents an
available release, after it becomes the current route. A manual check takes
over an outstanding request or queued prompt. Empty results are discarded
so a failed check can be retried immediately.
Reading `modsProvider` alone builds an empty state. The explicit
[loadModsData](../lib/src/library/library.dart) command performs the scan.
Successful scans publish the snapshot as soon as the folder filters are ready.
There is no minimum loading indicator duration.

```mermaid
flowchart TD
    Start[Startup or refresh] --> Load[loadModsData]
    Load --> Catalog[Scan backup catalog]
    Catalog --> Index[Scan local asset files]
    Index --> Loader[loadLibrary]
    JSON[Entry JSON files] --> Loader
    Prefs[Preferences] --> Loader
    Loader --> Snapshot[Library snapshot]
    Snapshot --> State[Library state and folder filters]
    State --> Views[Selection and filtered views]
    Catalog --> Matches[Matched backup view]
    State --> Matches
    Prefs --> Matches
```

The [loader](../lib/src/library/loading/library_loader.dart) discovers paths,
reads headers, binds legacy audio choices and gets the asset URLs of every
definition. [UrlCache](../lib/src/library/loading/url_cache.dart) keeps those between
starts, so only new and changed definitions are read whole.
On every refresh the header isolate reads up to 1 KiB first. A complete
title (filename for Saved Objects) and terminated numeric EpochTime in
the first ten lines let it stop there. Otherwise it feeds the prefix and
the remainder of the same handle through the ten-line parser, preserving
Date fallback and split UTF-8 characters.
Entries that aren't in the cache are split among workers by the byte size from the header's file stat.
These read the whole definition and report missing or truncated files, which
make the scan incomplete. Empty definitions do too, and links whose target is missing,
because it can be a folder on a drive that isn't connected. An asset folder that can't be
read has the same effect, but the library still loads.
[Worker code](../lib/src/library/loading/library_isolates.dart) handles file
processing.
A missing configured root is a load error. A partial scan can produce warnings
and incomplete results. Preserve retry behavior and avoid pruning unseen entries
on incomplete evidence. Backup scan failure can surface as a warning while
library loading continues.

One [worker for each asset folder](../lib/src/assets/asset_folder_worker.dart)
starts before the entries are known. It lists the folder, and counts which URLs
have a file there while other definitions are still being read. Each worker gets
the entries in the same order, which is how the loader finds their counts. At the
end it hands over its
[file map](../lib/src/assets/asset_file_map.dart). Sending that map to other
workers would copy it for each of them.
[Listing](../lib/src/assets/folder_listing.dart) calls `readdir` on macOS and
Linux and falls back to Dart, which Windows always uses.

[LibraryUrls](../lib/src/library/library_urls.dart) holds the URLs of all loaded
entries in memory. Cleanup, deletion, sharing and URL checks rely on it. A load
replaces it only at its end, except for entries that changed meanwhile. An entry
that is missing there is unknown, not without assets. Cleanup and deletion then
refuse to run, and deleting a single file warns. The same goes for an incomplete
scan. Wrap changes to the URLs in a definition in `beginEdit` and `endEdit`, which
keep the entry unknown meanwhile, and after an error. After a failed load, the
entries from before can't be changed until the next one succeeds.

`UrlCache` stores the packed URLs with the revision of their file, in the Hive box
`ModUrlsV4` in the [data folder](adr/0006-data-folder.md). Only loads use it, and
`LibraryUrls` gets the same from it as from the file. Headers are still read each time,
so a definition that is gone or can't be opened counts as skipped. Every part is stored
as soon as it's read, without the load waiting for that. Only a complete load removes
entries. When the file can't be opened, such as while it's in use, everything is read as
before. A damaged file is made again. When clearing fails, the load warns, and what is
stored isn't used until clearing it works. After a change to the rules for finding URLs,
raise the number in `UrlCache`.

The revision of a definition combines modification time, byte count and embedded
timestamp. The results of URL checks have the revision of the file they were made for, and
don't count for another. An edit preserving all three goes unnoticed by them and by `UrlCache`
until the Vault cache is cleared. [Storage](../lib/src/storage/storage.dart) only keeps the results in
memory until the app closes, because a file can be uploaded again under the same URL. At
the start it deletes those that earlier versions stored.

After a load, an entry has its counts, but its
[assets](../lib/src/assets/asset_lists.dart) are only created when read. They
use the file map of that load, so they always agree with the counts. Use
`hasType` to ask for the kinds of assets of many entries.

[HiddenEntries](../lib/src/library/hidden_entries.dart) knows what the library leaves
out: Saved Objects while the setting is off, excluded subfolders and files that appeared
after the load. It also has the loaded entries whose file changed since. Cleanup, deletion,
the sharing check and renaming of asset files read them when needed. This adds to
`LibraryUrls` and never replaces it, because there an entry is unknown while it changes.
Files that can't be read, or a missing folder, block a deletion in the same way as an
incomplete scan. A bulk action reads them once, so it doesn't notice what the game saves
meanwhile.

Names are read with their escapes. Versions up to 2.2 cut them at the first quote, and
backups have file names from that. [Matching](../lib/src/backups/catalog/existing_backups_state.dart)
tries the names from then after the current one, and a new backup gets the current one.

An entry can use one URL as a model and as an image. Then its role in `EntryUrls` has both
JSON keys, and it is an asset of each type. Ask with `isAssetOfType`.

[The creation date](../lib/src/shared/platform/created_time.dart) comes from the system,
because Dart only has it on Windows. Replacing a file keeps it on Windows and macOS. Linux
can't set it, so there an edited entry counts as new.

## Where to look for truth

| Question | Authority | Derived or cached data |
| --- | --- | --- |
| Which entry is this? | JSON kind and canonical path, encoded by [libraryEntryKey](../lib/src/library/mod.dart) | Title, stem, selection and filtered position can collide or change |
| Which assets does it reference? | Entry JSON | Parsed URLs in [LibraryUrls](../lib/src/library/library_urls.dart), and in [UrlCache](../lib/src/library/loading/url_cache.dart) between starts |
| What is available locally? | Files on disk | [Asset index](../lib/src/assets/asset_index.dart) and per-entry counts |
| Which archives exist? | Files in the backup location | [Catalog](../lib/src/backups/catalog/existing_backups.dart) and [count cache](../lib/src/backups/catalog/backup_cache.dart) keyed by path, modification time and size, or by their hash when that is too long for Hive. A damaged cache file is replaced at the start |
| Which backup applies? | [Filename and precedence rules](../lib/src/backups/catalog/existing_backups_state.dart) | Stored `Mod.backup` and status, plus the reverse association in the backup view |
| Which preferences survive restart? | Hive AppData through storage | Current settings and directories in Riverpod, including defaults |

Clearing the Vault cache discards rebuildable data, including `UrlCache`, and the URLs that earlier
versions stored in the same folder, in `ModUrls` (releases up to 2.1) and `ModUrlsV2` (2.2
development versions). Without that they stay for a return to one. Version 2.1
only compares the date inside an entry, so after edits made since then it can use
old URLs, also in its cleanup. Clear the Vault cache before going back, and it
reads them again. An [audio override](adr/0001-entry-preferences.md) survives
cache clearing and exclusion. Explicitly returning to the global setting removes
the override. Check migrations against both old and current data.

## Follow an operation

### Choose what the page shows

The Vault has one page. Its [selector](../lib/src/library/ui/mods_selector.dart) shows the
mods, saves, saved objects or backups. The [section](../lib/src/library/library_section.dart)
is `selectedModTypeProvider`, or the backups when `showBackupsProvider` says so.
Change it with `showMods` and `showBackups`, which clear the search and the selection.
Without a backup folder there's no Backups, and removing the folder leads to the mods.

The selected backups are paths, looked up in the catalog, so a deleted one drops out.
[`backupContentsProvider`](../lib/src/backups/backup_providers.dart) reads the list of files
of the selected one from the end of the archive, without unpacking. It reads again when the
file's time or size changes. A damaged list is an error there, while the asset count is zero.

### Create and match a backup

[Backup creation](../lib/src/backups/backup.dart) resolves a destination,
then runs lookup and writing in separate isolates.

1. [Lookup](../lib/src/backups/creation/backup_lookup.dart) accepts an indexed
   regular file in the configured type directory with an exact
   [canonical stem](../lib/src/assets/asset_name.dart) match, including Steam aliases.
   A valid hit bypasses sibling checks. On a stale or absent path, index that
   directory once per type for this backup. Ignore links and `.tmp`, `.part`
   and `.partial` files. A unique stem can recover a changed extension.
   Skip and count missing or ambiguous references. Append the JSON and any
   existing image after the deduplicated asset paths.
2. The [writer](../lib/src/backups/creation/backup_writer.dart) builds
   slash-separated names relative to the saves parent for sources inside
   saves, otherwise the mods parent. It rejects paths outside the selected
   parent. [ZIP STORE](adr/0003-streaming-backups.md) still applies.
   [Deferred checksums and readback](adr/0005-verified-backups.md) replaced
   the original parallel checksum pass.
   Stream each source once, checking its size and modification time before
   and after reading. Compute CRC-32 from the bytes written.
3. Close the staged ZIP in its unique directory beside the target. Reset
   file progress for verification. Reopen it and check the directory, ordered
   names, sizes, STORE method and each payload's CRC against the ZIP record.
   Rename over the target only after every check passes. Unless the caller
   allows a replacement, fail if anything is at the target before writing or
   right before the rename. "Replace if out of date" allows it only for the
   version of the file that was judged.
   Staging cleanup is best effort. A failure before rename leaves the old
   backup in place. A later failure does not roll back the rename.
4. Check for a nonempty regular file, update the catalog with the asset count
   and report any skipped references. The [created outcome](../lib/src/backups/backup_state.dart)
   carries only archived asset paths. A JSON-only backup can succeed with
   no assets. Verification checks only the files included in the archive.
   Missing or ambiguous references still warrant a warning.

[Post-backup cleanup](../lib/src/assets/deletion/delete_assets.dart) depends on
the outcome. A created backup restricts deletion to archived paths. Without a new
backup nothing is deleted: not after a failure or cancellation, and not when a
[bulk action](../lib/src/bulk_actions/bulk_actions.dart) keeps an existing backup. That one
can lack files, and nobody checks it. Preserve this in
[deletion tests](../test/assets/delete_assets_test.dart).

The catalog can lack a backup, such as one in a linked folder, or be older than
the files. So a bulk action [applies the chosen option](../lib/src/backups/creation/backup_target.dart)
to what is on disk, both to the matched backup and to any file at the target. "Replace if out
of date" keeps a file whose age can't be compared. The [single backup dialog](../lib/src/backups/ui/dialogs/single_mod_backup_dialog.dart)
asks before it replaces anything but the matched backup, and also when that one could belong to
another entry. Without another entry in the library, the JSON file in the backup still tells if
it was made for one with an earlier name or one that is gone.

Two entries can have the same backup filename. A bulk action keeps each backup that it has
just written: a later entry with that filename gets no backup and no cleanup, only a warning
that names both. The paths are compared as they are on the disk, because most disks of
Windows and macOS ignore case. After a refresh both entries match that backup.
So when another entry of the library has the filename too, a bulk action looks for the
entry's own JSON file in the archive. Without it, or when the archive can't be read, the
backup could belong to the other one: it is kept, nothing is deleted, and a warning names
both. The entries of the whole library count, not only those in the run. The owner can still
update its backup while its JSON file has the same path as in the archive. Renaming an entry
without its backup matches it again by its new name. If that was the owner, the name is no
longer shared, and the backup counts as that of the entry that still has it. The dialog for a
single backup has the same check, but asks instead.

[Filename rules](../lib/src/backups/backup_filename.dart) distinguish Workshop
items, saves and saved objects. For example, a nonnumeric Workshop stem `piece`
can yield `Game.ttsmod` or `Game (piece).ttsmod`. With forced names enabled,
the latter takes precedence with standard fallback. Within a filename the newest
modification time wins, then the lexicographically first path breaks ties.

`getModBackupStatus` in the library reports no backup for no match. A match no
newer than a known entry timestamp is out of date. Otherwise the archive asset
count is compared with the existing local count. A matching count alone gives
no guarantee that every referenced asset is present or intact.

### Import and restore

[Import](../lib/src/backups/restore/import_backup.dart) coordinates user
interaction and publication. [Restore](../lib/src/backups/restore/backup_restore.dart)
resolves targets before writes, supports Windows separators and custom save
roots, handles conflicts and stages individual files beside their destinations.
Cancellation during conflict resolution leaves files untouched. Primary JSON
failure stops the import. Later asset failures can leave a partial restore.
One worker isolate keeps the ZIP open and streams entries to staging files.
The decoder checks size and CRC during extraction, before each rename.
When conflict handling is enabled and a local JSON exists, the worker reads
both JSON texts. It asks for a decision only if both timestamps parse and
the local one is newer. Keeping that JSON still allows asset restoration.
The UI isolate handles callbacks. The worker receives paths, directories,
compact library records and a reply channel. Progress counts entries as
they begin, including skipped and failed entries. Inspect the result for failures.
Only successful writes belong in the index. Preserve the
[ambiguity rule](adr/0002-backup-matches.md) when changing destination selection.

[Several backups](../lib/src/backups/ui/backup_actions.dart) are imported from the oldest file
to the newest, so the newest backup of an entry has the last word. The user chooses once what
happens to newer local JSON files. A local file with another game name in it is asked about
each time, because the game gives everybody the same names, such as `TS_Save_1`. Workshop IDs
are the same mod under any name.
"Import JSON" asks before it replaces files. "Skip backups that are already imported" skips each backup
that an entry uses, also when several entries fit. It skips older backups with the same name
only if the name ends with a Workshop ID, because other names can belong to several entries.

### Download, cancel and clean up

The [Dio provider](../lib/src/shared/dio_provider.dart) shares one client
across release checks, Workshop installation and asset downloads. Riverpod
closes the client when the provider is disposed. The connection timeout is
15 seconds. Release checks and Steam metadata use a 15-second receive
timeout. Assets, BSON and previews use 60 seconds. A receive timeout is the
longest pause between two parts of a file, not a limit for the whole file. A slow
download may take hours as long as data arrives, so never add a limit for its total
time.

[Transfers](../lib/src/downloads/transfer.dart) of assets and Workshop files continue
after a lost connection where they stopped. They ask for the rest with `Range` and
`If-Range`, and start over if the server sends the whole file, another version or
another part, or never gave a strong ETag or a date. Compressed answers also start over.
Without a part to continue from, a download has three attempts. With one, it only gives
up after about a minute without new data, because the part can be hours of work. Once a
server doesn't continue, every failure counts, so that a file can't start over forever.
The Workshop details have three attempts too, a preview only one.

Asset downloads read up to 100 bytes of the completed temporary file for
HTML rejection and the file extension. The handle closes before cleanup or
rename. Keep the HTML window at 100 bytes if MIME signatures ever need more.
Web pages and empty files count as failures and are never kept.
[Extensions](../lib/src/assets/asset_extension.dart) follow the content. Files are found by
their name without the extension, so those from earlier versions with another one still count.

[Download rules](../lib/src/downloads/download_rules.dart) say what a web page is,
which failures are tried again, which domains are excluded and what an answer means for
a URL. Only a clear answer, such as 404 or endless redirects, makes a URL invalid. Server errors, 408, 425,
429, timeouts, untrusted certificates and lost connections leave it unchecked. An entry is
only complete when no file is missing, also if the URL of a missing one is invalid. A check that found nothing invalid but left
URLs unchecked isn't stored. Downloads and checks both try Steam links again with a
final slash. Links with the same file name share one worker, because they also share
the temporary file. They only count as failures if none of them gives the file.

[Downloads](../lib/src/downloads/download.dart) return a status and may return
an updated entry and how many files failed. They send no other requests and open no
results window: the log has a line for each failure, and only a URL check changes which
URLs are known to be invalid. Check busy and cancelled outcomes before continuing. For [single actions](../lib/src/library/ui/details/selected_mod_action_buttons.dart),
use the returned entry and ask before backing up after cancellation, including
any pending cleanup in the decision. [Bulk actions](../lib/src/bulk_actions/bulk_actions.dart)
stop on cancellation. Keep in-flight probes and transfers accounted for until
they finish. Workshop installation has its own [file replacement logic](../lib/src/shared/platform/json_file.dart).
An interrupted change can leave a `.vault-stage-…` file, or on Windows the version before
as `.vault-previous`. The next update removes them, the second one only if the current
file is complete. Conversion, replacement and the preview run in a worker, so the window
can react. Cancel works until the replacement starts; the cover still
follows, because later updates wouldn't bring it. Mods by ID have their own state,
`isDownloadingMods`, which keeps the app busy without the progress bar in the details.
After writing a cover, call [`coverChanged`](../lib/src/shared/widgets/cover_image.dart),
because Flutter keeps decoded images by path.
Workshop previews are optional. The downloader decodes the preview once,
center-crops and resizes it in memory, then writes only the final 256 × 256
PNG. A missing or undecodable preview still allows the mod to be indexed.

For deletion, check [asset ownership](../lib/src/assets/deletion/asset_deletion.dart)
and the [calling notifier](../lib/src/assets/deletion/delete_assets.dart).
A filtered view can omit other owners. Missing coverage cannot authorize deletion.
In a bulk backup, a file stays until all chosen entries that use it have their backup.

A new URL gives its asset file a new name, if the user wants that.
[AssetRenamer](../lib/src/library/loading/library_isolates.dart) never replaces a file:
one with the new name already belongs to the new URL. If anything still uses the old
file, or that isn't known, the entry gets a copy.
[AssetUsers](../lib/src/library/asset_users.dart) knows who uses a file, and goes through
all URLs only once in a bulk action. `replaceUrls` replaces whole URLs, in one pass.

Every change to a definition goes through
[replaceJsonFile](../lib/src/shared/platform/json_file.dart), so that a crash or a full disk
leaves the old one complete.
Refresh affected entries when shared files change. `refreshModsWithSharedAssets` in the
[library](../lib/src/library/library.dart) finds them in a worker, which compares the packed
URLs in place, because creating a string for each takes seconds in a large library.

### Apply settings

[Save](../lib/src/settings/settings.dart) validates proposed directories, computes
refresh needs, persists changes and then publishes them. Reset uses the same
path. Directory changes, ignored subfolders, global audio filtering and Saved
Objects visibility can trigger an immediate reload. Hiding Saved Objects also
repairs the active selection when needed. A visual change alone skips the scan.
The font size of asset URLs doesn't wait for Save: each click shows and stores it.
Changing the default backup folder has a separate [save and reload command](../lib/src/settings/directories/directories.dart).

### Tell the user what happened

[Log](../lib/src/logging/log.dart) gets a line when an action starts and when it
ends, and one for each failure with the entry, the file or URL and the reason.
Files that succeed get none. A bulk action has one first and one last line, so what
it calls checks `bulkActionsProvider` and only reports failures. A single download writes its
last line after the counts of other entries are refreshed, right before the progress bar goes away. In bulk downloads, backups and asset deletions, an entry that
fails in an unexpected way doesn't stop the others, and the app is ready again at the end.

- Log in the notifier that does the work, not in a widget, which can be gone by then.
- [Pop-ups](../lib/src/shared/widgets/snack_bar.dart) are only for an immediate
  answer to a click, such as "copied" or an invalid name. The images viewer also has
  them for a deleted file, because the panel isn't visible there.
- While the [Vault](../lib/src/app/vault.dart) is shown, it logs asynchronous errors
  that nothing catches. Errors while building widgets only go to the console.

The [panel](../lib/src/logging/ui/log_panel.dart) is on both pages and shares its
state. Whether it is open and its height are in the `AppData` box. Going to an entry clears the
search and filters only if they hide it.

[LogFile](../lib/src/logging/log_file.dart) writes the same lines to `logs/vault.log` in
the [data folder](adr/0006-data-folder.md). The first line of a run renames the files of
the runs before it, up to `vault.4.log`. Lines that arrive during a write are
written together afterwards, so actions never wait for the disk. When a file would pass
1 MB, its newest half stays. A write that fails loses lines, but never stops an action.

### Show text

Every text that users see is in [app_en.arb](../lib/src/localization/app_en.arb), also the log
and the reasons of failures. Code gets it from [`appText`](../lib/src/localization/app_text.dart)
instead of a `BuildContext`, because notifiers, enums and workers need it too.

- Counted nouns use a plural message, such as `modCount`. Keep a sentence in one message with
  placeholders, so that a translation can change the order.
- Only the first word and names have a capital, such as "Copy file name" and "Show Saved Objects".
  The verb is "back up", and a button says what it does, such as "Delete" instead of "Confirm".
  Reasons after a comma start small and have no period.
- Stored and compared values are not text. The settings file has the `storedName` of a sort
  option, and `AssetTypeEnum.folderName` is a folder in Mods and in backups.
- The [changelog](../lib/src/app/help/changelog.dart) stays in English, outside the file.

English is the only language. Another one needs its own ARB file, a way to choose it, an
`appText` that follows the choice and rebuilds the window, the same choice in each worker
isolate, and dates in its format.

## Page layout

[AssetViewSplit](../lib/src/library/ui/asset_view_split.dart) puts the cards, with the log
panel below them, next to the asset view. Mods and backups share
[the asset view's share of the width](../lib/src/library/asset_view_share.dart), which is
saved in `AppData` at the end of a drag. The cards keep at least 520 pixels and the asset
view 340, without the panel around it. A window without room for both shows the asset view with a third and leaves the
saved share alone.

While the width changes, the cards get a new size without being built again, and
[TopRow](../lib/src/library/ui/grid/top_row.dart) corrects the scroll offset during the
layout, so the top row stays in view when the number of columns changes. Lists that scroll
on this page use [ScrollbarStrip](../lib/src/shared/widgets/scrollbar_strip.dart), which
keeps the scrollbar visible and off the items.

The [View button](../lib/src/library/ui/view_button.dart) chooses a grid or a list, which the
settings keep separately for backups and the other sections, and one of three
[sizes](../lib/src/library/view_size.dart). The grids share one size and the lists another,
also in `AppData`. Resetting the settings changes neither.

The [theme](../lib/src/app/theme.dart) and the widgets take the colors that belong to the look
from [VaultColors](../lib/src/shared/widgets/vault_style.dart), named after what they are for.
Colors with a meaning, such as green for a file that exists, stay where they are used.

## Riverpod dependencies worth checking during changes

Riverpod 3 uses `AsyncNotifierProvider` for [library state](../lib/src/library/library_providers.dart)
and `NotifierProvider` for [asset deletion](../lib/src/assets/asset_providers.dart).
The migration retained 12 `StateNotifierProvider` and eight `StateProvider`
declarations via `hooks_riverpod/legacy.dart` to preserve existing lifecycles.
If migrating a provider, test initialization, disposal and
pending work. For example, the default backup folder command checks
`ref.mounted` after saving and awaits the reload.

During the Riverpod 3 migration, `setFolders` read its own notifier through
its provider. This self-dependency turned a successful scan
into an error caught by `loadModsData`. The [filter notifier](../lib/src/library/filtering/sort_and_filter.dart)
now collects all three folder sets locally and publishes them together.

Feature registration files group declarations. An import cycle alone says
little about runtime behavior. Trace constructors and `build` first, then
`ref.watch` subscriptions, then action-time `ref.read` calls. The
[application busy flag](../lib/src/app/app_providers.dart) aggregates operation
state for the UI. Workers still need their own cancellation and failure handling.

- Bulk operations call backup creation. Backup creation reads bulk status to
  leave out per-item lines in the log. Preserve single success and error reporting.
- Library load reads settings and directories. Saving those can explicitly
  request a reload. Check for duplicate loads when moving coordination.
- Creation callers refresh the mod after catalog publication. Deletion asks the
  library to rematch affected entries against the new catalog. Check both views
  after adding, renaming or deleting an archive.
- **Open verification case.** The [derived backup view](../lib/src/backups/backup_providers.dart)
  watches `forceBackupJsonFilename`. Changing that preference alone is absent
  from the settings reload conditions. With both example filenames present,
  toggle it and compare the library's stored match and context menu with the
  backup view before refreshing. Confirm with a test before treating divergence
  as a reproduced bug.

See [testing](testing.md) for regression cases and [performance](performance.md)
for measurement boundaries.
