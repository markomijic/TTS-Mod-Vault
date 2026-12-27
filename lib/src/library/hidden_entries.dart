import 'dart:convert' show jsonDecode, utf8;
import 'dart:io' show File;
import 'dart:isolate' show Isolate;

import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show EntryUrls;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsStatusEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show libraryUrlsProvider, modsProvider;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart'
    show extractUrlsFromJsonBytes, extractUrlsFromJsonString, getJsonFilesInDirectory;
import 'package:tts_mod_vault/src/library/library_urls.dart' show LibraryUrls;
import 'package:tts_mod_vault/src/library/mod.dart'
    show ModTypeEnum, libraryEntryKey;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;

/// What entries on the disk use, as far as the library doesn't know it.
class HiddenScan {
  const HiddenScan({
    this.urls = const {},
    this.kinds = const {},
    this.names = const {},
    this.unreadable = const {},
    this.read = const {},
  });

  /// By entry key, like the next two.
  final Map<String, EntryUrls> urls;
  final Map<String, ModTypeEnum> kinds;

  /// The folder and the file, because reading the title isn't worth it.
  final Map<String, String> names;

  /// Reasons by path. If there are any, nothing may be deleted, because these
  /// can use any file.
  final Map<String, String> unreadable;

  /// What was read, by path. The next scan only reads files that changed.
  final Map<String, ReadEntry> read;
}

/// The time and size of a file, and its URLs.
typedef ReadEntry = ({String stamp, EntryUrls urls});

/// Entries that the library leaves out: Saved Objects while the setting is off,
/// excluded subfolders, and files that appeared after the last load. Also the
/// loaded entries whose file changed since. They use asset files too, so cleanup
/// and deletion have to know them. This adds to [LibraryUrls], but doesn't replace
/// it: there, an entry is unknown while the Vault changes its URLs.
///
/// Read only when needed, because a load would take longer with them.
class HiddenEntries {
  HiddenEntries(this.ref);

  final Ref ref;
  Future<HiddenScan>? _kept;
  Map<String, ReadEntry> _read = const {};

  /// A bulk action gets the same result for each entry until [forget].
  Future<HiddenScan> scan() {
    if (ref.read(bulkActionsProvider).status == BulkActionsStatusEnum.idle) {
      return _scan();
    }
    return _kept ??= _scan();
  }

  void forget() => _kept = null;

  Future<HiddenScan> _scan() async {
    final directories = ref.read(directoriesProvider);
    final urls = ref.read(libraryUrlsProvider);
    final mods = ref.read(modsProvider.notifier).getAllMods();
    final scan = await _scanInWorker(
      [
        // First, because the folder of the saves contains it.
        if (directories.savesDir.isNotEmpty) ...[
          (directories.savedObjectsDir, ModTypeEnum.savedObject, true),
          (directories.savesDir, ModTypeEnum.save, false),
        ],
        // A new installation has none, but a drive can also be gone.
        if (directories.modsDir.isNotEmpty)
          (
            directories.workshopDir,
            ModTypeEnum.mod,
            !mods.any((mod) => mod.modType == ModTypeEnum.mod)
          ),
      ],
      [
        for (final mod in mods)
          (path: mod.jsonFilePath, revision: urls[mod.entryKey]?.revision),
      ],
      _read,
    );
    _read = scan.read;
    return scan;
  }
}

// On its own, so that the closure carries nothing else along.
Future<HiddenScan> _scanInWorker(
        List<_Folder> folders,
        List<_Shown> shown,
        Map<String, ReadEntry> read) =>
    Isolate.run(() => _scanHiddenEntries(folders, shown, read));

/// Whether the folder may be missing comes last.
typedef _Folder = (String path, ModTypeEnum kind, bool isOptional);

/// The revision is null if the URLs of the entry aren't known.
typedef _Shown = ({String path, String? revision});

/// Reads the definitions in [folders] that aren't among [shown] or changed since,
/// unless they are the same as in [before].
Future<HiddenScan> _scanHiddenEntries(List<_Folder> folders,
    List<_Shown> shown, Map<String, ReadEntry> before) async {
  final revisions = {
    for (final entry in shown) p.canonicalize(entry.path): entry.revision,
  };
  final seen = <String>{};
  final urls = <String, EntryUrls>{};
  final kinds = <String, ModTypeEnum>{};
  final names = <String, String>{};
  final unreadable = <String, String>{};
  final read = <String, ReadEntry>{};
  for (final (folder, kind, isOptional) in folders) {
    final scan = await getJsonFilesInDirectory(
        directoryPath: folder,
        ignoredSubfolders: const [],
        // Reading is enough. The library puts them back when it shows them.
        includeDisplaced: true,
        optional: isOptional);
    if (scan.warnings.isNotEmpty) unreadable[folder] = scan.warnings.join(', ');
    for (final path in scan.paths) {
      final canonical = p.canonicalize(path);
      if (!seen.add(canonical)) continue;
      try {
        final file = File(path);
        final stat = file.statSync();
        final stamp = '${stat.modified.microsecondsSinceEpoch}:${stat.size}';
        // A revision also has the date in the definition, after these two.
        if (revisions[canonical]?.startsWith('$stamp:') ?? false) continue;
        final known = before[path];
        final entry = known?.stamp == stamp
            ? known!
            : (stamp: stamp, urls: EntryUrls.of('', _urlsIn(file)));
        read[path] = entry;
        final key = libraryEntryKey(kind, path);
        urls[key] = entry.urls;
        kinds[key] = kind;
        names[key] = p.join(p.basename(p.dirname(path)), p.basename(path));
      } catch (error) {
        unreadable[path] = failureReason(error);
      }
    }
  }
  return HiddenScan(
      urls: urls,
      kinds: kinds,
      names: names,
      unreadable: unreadable,
      read: read);
}

Map<String, String> _urlsIn(File file) {
  final bytes = file.readAsBytesSync();
  try {
    return extractUrlsFromJsonBytes(bytes);
  } on FormatException {
    // Excluded folders can have JSON files that aren't from the game. Those are
    // fine as long as they are complete.
    final text = utf8.decode(bytes);
    jsonDecode(text);
    return extractUrlsFromJsonString(text);
  }
}
