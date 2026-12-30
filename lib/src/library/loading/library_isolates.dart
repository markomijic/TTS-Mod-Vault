import 'dart:convert' show LineSplitter, jsonEncode, utf8;
import 'dart:typed_data' show Uint8List;
import 'dart:io'
    show Directory, File, FileSystemEntity, FileSystemEntityType, FileSystemException, Link, Platform, RandomAccessFile;

import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/shared/platform/created_time.dart'
    show createdSeconds;
import 'package:tts_mod_vault/src/shared/platform/json_file.dart'
    show copyFile, isDisplacedJson, recoverJsonFile, replaceJsonFile;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:intl/intl.dart' show DateFormat;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/assets/asset_lists.dart'
    show AssetLists;
import 'package:tts_mod_vault/src/assets/asset_urls.dart'
    show EntryUrls, addRole, isAssetOfType;
import 'package:tts_mod_vault/src/assets/asset.dart'
    show Asset;
import 'package:tts_mod_vault/src/backups/backup_status.dart'
    show ExistingBackupStatusEnum;
import 'package:tts_mod_vault/src/library/loading/asset_url_scanner.dart'
    show scanAssetUrls;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/mod.dart'
    show AudioAssetVisibility, ModTypeEnum, InitialMod;
import 'package:tts_mod_vault/src/assets/asset_name.dart'
    show
        assetStemKey,
        assetUrlKey,
        getFileNameFromURL,
        newSteamUserContentUrl,
        oldCloudUrl;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

// Two branches:
// 1. Anything with a scheme (https://, steam://, s3://, ...) is taken verbatim
//    up to a {, } or " - TTS treats the value as an opaque URL it just fetches,
//    so we must accept hosts that aren't domain-shaped (e.g. https://something,
//    raw IPs, ports, query strings).
// 2. Scheme-less but domain-shaped values (e.g. www.example.com/path).
// The {}/" exclusion still lets us split multi-language values like
// {en}https://a.com{fr}https://b.com and strip the {en} prefixes.
final urlRegex = RegExp(
  r'[a-zA-Z][a-zA-Z0-9+.-]*:\/\/[^{}"]+|[a-zA-Z0-9.-]+\.[a-z]{2,}(?:\/[^{}"]*)?',
  caseSensitive: false,
);
// The whole value, with escaped quotes such as in "The \"Big\" Game".
final _nicknameRegex =
    RegExp(r'"Nickname"\s*:\s*"([^"\\]*(?:\\.[^"\\]*)*)"');
final _saveNameRegex =
    RegExp(r'"SaveName"\s*:\s*"([^"\\]*(?:\\.[^"\\]*)*)"');
final _epochRegex = RegExp(r'"EpochTime"\s*:\s*(\d+)');

class ExtractedUrls {
  final Map<String, String> skippedPaths;

  /// By entry key
  final Map<String, EntryUrls> urls;

  ExtractedUrls({required this.skippedPaths, required this.urls});
}

class UpdateUrlPrefixesParams {
  final String modJsonFilePath;
  final List<String> oldPrefixes;
  final String newPrefix;
  final bool renameFile;

  /// The files of each URL. There can be one for each type of asset.
  final Map<String, List<String>> assets;

  /// The keys of files that other entries use, or null if that isn't known.
  final Set<String>? usedByOthers;

  UpdateUrlPrefixesParams(
    this.modJsonFilePath,
    this.oldPrefixes,
    this.newPrefix,
    this.renameFile,
    this.assets, {
    this.usedByOthers,
  });
}

class UpdateUrlPrefixesResult {
  final bool updated;
  final String jsonString;

  /// All URLs that the definition has now, if it was [updated].
  final List<String> urls;

  /// Files that kept their old name, by path, with the reason.
  final Map<String, String> failedRenames;

  UpdateUrlPrefixesResult({
    required this.updated,
    required this.jsonString,
    required this.urls,
    this.failedRenames = const {},
  });
}

class RenameModParams {
  final String jsonFilePath;
  final String newSaveName;

  RenameModParams(this.jsonFilePath, this.newSaveName);
}

/// The name in a definition, or null. A saved object usually has no name of its
/// own, so the first object with one counts.
String? gameNameIn(String json) {
  for (final pattern in [_saveNameRegex, _nicknameRegex]) {
    for (final match in pattern.allMatches(json)) {
      final name = _decoded(match[1]!).trim();
      if (name.isNotEmpty) return name;
    }
  }
  return null;
}

final _nameEscape = RegExp(r'\\(?:(["\\/])|u([0-9a-fA-F]{4}))');

/// Reads the escapes in a name. Line breaks and the like stay as they are
/// written, because a name is one line and also becomes a file name.
String _decoded(String text) => !text.contains(r'\')
    ? text
    : text.replaceAllMapped(_nameEscape, (match) {
        if (match[1] != null) return match[1]!;
        final code = int.parse(match[2]!, radix: 16);
        return code < 0x20 ? match[0]! : String.fromCharCode(code);
      });

/// Replaces the top-level "SaveName" value in the mod's JSON file with
/// [params.newSaveName]. Only the captured value is replaced so the key,
/// spacing and surrounding quotes are preserved. Returns `false` when the file
/// has no "SaveName" property (e.g. saved objects).
Future<bool> renameModSaveNameIsolate(RenameModParams params) async {
  final file = File(params.jsonFilePath);
  final jsonString = await file.readAsString();

  final match = _saveNameRegex.firstMatch(jsonString);
  if (match == null) return false;

  // jsonEncode returns a quoted, escaped string; strip the surrounding quotes
  // to get the inner content that goes between the existing quotes.
  final encoded = jsonEncode(params.newSaveName);
  final escapedInner = encoded.substring(1, encoded.length - 1);

  // The match always ends with `"<value>"`, so the captured value occupies the
  // range just before the final closing quote. Replacing only that range keeps
  // the key, spacing and quotes intact. (Dart's Match has no per-group offsets.)
  final full = match.group(0)!;
  final oldValue = match.group(1)!;
  final innerStart = match.start + (full.length - 1 - oldValue.length);
  final innerEnd = match.start + full.length - 1;

  final newJson = jsonString.replaceRange(innerStart, innerEnd, escapedInner);

  await replaceJsonFile(file, newJson, mustParse: false);
  return true;
}

/// Reads the asset URLs of entries.
ExtractedUrls extractUrlsInIsolate(List<InitialMod> batch) {
  final skippedPaths = <String, String>{};
  final urls = <String, EntryUrls>{};
  // One buffer for all, because a new one for each file costs as much as reading.
  var buffer = Uint8List(1024 * 1024);
  for (final mod in batch) {
    try {
      final file = File(mod.jsonFilePath).openSync();
      final int length;
      try {
        length = file.lengthSync();
        if (length > buffer.length) buffer = Uint8List(length * 2);
        readFully(file, buffer, length);
      } finally {
        file.closeSync();
      }
      final bytes = Uint8List.sublistView(buffer, 0, length);
      urls[mod.entryKey] =
          EntryUrls.of(mod.revision, extractUrlsFromJsonBytes(bytes));
    } catch (e) {
      skippedPaths[mod.jsonFilePath] = e.toString();
    }
  }
  return ExtractedUrls(skippedPaths: skippedPaths, urls: urls);
}

/// One read may return less than asked for, for example from a network folder.
/// Part of a definition can look complete, so that must not go unnoticed.
void readFully(RandomAccessFile file, Uint8List buffer, int length) {
  for (var end = 0; end < length;) {
    final count = file.readIntoSync(buffer, end, length);
    if (count <= 0) {
      throw FileSystemException(appText.bytesRead(end, length), file.path);
    }
    end += count;
  }
}

/// Same result as [extractUrlsFromJsonString], for a complete definition.
/// Throws a [FormatException] if it's cut off or isn't text.
Map<String, String> extractUrlsFromJsonBytes(Uint8List bytes) {
  final urls = scanAssetUrls(bytes);
  if (urls != null) return _cleanUrls(urls);

  final content = utf8.decode(bytes);
  // Keep the permissive TTS URL extractor. Reject obvious truncation
  // without building a second full object tree in each worker.
  if (!content.trimLeft().startsWith('{') ||
      !content.trimRight().endsWith('}')) {
    throw FormatException(appText.expectedACompleteJsonObject);
  }
  return extractUrlsFromJsonString(content);
}

Future<Map<String, String>> extractUrlsFromJson(String filePath) async {
  final file = File(filePath);
  final jsonString = await file.readAsString();

  return extractUrlsFromJsonString(jsonString);
}

Map<String, String> extractUrlsFromJsonString(String jsonString) {
  Map<String, String> urls = {};

  try {
    // Use regex extraction instead of full JSON parsing. A single pass handles
    // both plain JSON and asset URLs embedded as escaped JSON in Lua scripts.
    urls = _extractUrlsWithRegex(jsonString);
  } catch (e) {
    debugPrint('extractUrlsFromJson error: $e');
  }

  return _cleanUrls(urls);
}

Map<String, String> _cleanUrls(Map<String, String> urls) {
  // The usual case, in which a copy would only take time.
  if (!urls.keys.any((url) =>
      url.startsWith('file:/') ||
      !_isPlainUrl(url) ||
      url.contains(oldCloudUrl))) {
    return urls;
  }

  final finalUrls = <String, String>{};
  void add(String url, String role) {
    final shown = url.replaceAll(oldCloudUrl, newSteamUserContentUrl);
    finalUrls[shown] = addRole(finalUrls[shown], role);
  }

  for (final url in urls.entries) {
    if (url.key.startsWith("file:/")) {
      continue;
    }
    if (_isPlainUrl(url.key)) {
      add(url.key, url.value);
      continue;
    }

    _processUrl(url.key, url.value).forEach(add);
  }

  return finalUrls;
}

/// [_processUrl] returns these unchanged.
bool _isPlainUrl(String url) {
  final host = url.startsWith('https://')
      ? 8
      : url.startsWith('http://')
          ? 7
          : url.length;
  return url.length > host && !url.contains('{') && !url.contains('}');
}

// Separates one url into multiple entries and/or removes {prefix} such as {en}
// Example input urlKey: {en}https://www.en-example.com{fr}https://www.fr-example.com
Map<String, String> _processUrl(String urlKey, String value) {
  final matches = urlRegex.allMatches(urlKey);

  final urls = matches.map((m) => m.group(0)).nonNulls.toList();

  Map<String, String> finalUrls = {};
  for (final url in urls) {
    final trimmedUrl =
        url.replaceAll(RegExp(r'\\[rn]'), ''); // Remove literal \r and \n
    finalUrls[trimmedUrl] = value;
  }

  return finalUrls;
}

// Single combined regex built once from all AssetTypeEnum subtypes.
// - alternation of every asset key in one pass (group 1 = key)
// - \\* before each quote tolerates escaped JSON embedded in Lua scripts
//   (e.g. \"MeshURL\": \"https://...\" spawned at runtime via spawnObjectJSON)
// - value capture (group 2) stops at the first " or \, i.e. the quote or the
//   \" that closes the value, except for the escapes in [unescapeUrl]
final _assetUrlRegex = (() {
  final assetKeys = [
    for (final value in AssetTypeEnum.values) ...value.subtypes,
  ].map(RegExp.escape).join('|');

  return RegExp(
    '\\\\*"($assetKeys)\\\\*"\\s*:\\s*\\\\*"'
    r'([^"\\]*(?:\\(?:/|u[0-9a-fA-F]{4})[^"\\]*)*)',
    caseSensitive: true,
  );
})();

// Fast regex-based URL extraction using exact AssetTypeEnum subtypes.
// Matches both plain JSON ("MeshURL": "...") and asset URLs embedded as escaped
// JSON inside Lua scripts (\"MeshURL\": \"...\") in a single pass.
Map<String, String> _extractUrlsWithRegex(String jsonString) {
  Map<String, String> urls = {};

  for (final match in _assetUrlRegex.allMatches(jsonString)) {
    final key = match.group(1);
    final url = match.group(2);
    if (key != null && url != null && url.isNotEmpty) {
      final decoded = unescapeUrl(url);
      urls[decoded] = addRole(urls[decoded], key);
    }
  }

  return urls;
}

/// Builds AssetLists from URLs with O(1) existence checks
/// This function runs in isolate and doesn't have access to Riverpod
/// Returns: (AssetLists, totalCount, existingCount, hasAudio)
(AssetLists, int, int, bool) buildAssetListsFromUrls(
  Map<String, String> urlsData,
  Map<String, String> assetBundles,
  Map<String, String> audio,
  Map<String, String> images,
  Map<String, String> models,
  Map<String, String> pdf,
  bool ignoreAudioGlobal,
  String entryKey,
  Map<String, AudioAssetVisibility> modAudioPreferences,
) {
  // Group URLs by type
  Map<AssetTypeEnum, List<String>> urlsByType = {
    for (final type in AssetTypeEnum.values) type: [],
  };

  // Track if mod has audio assets (regardless of filtering)
  bool hasAudioInJson = false;

  for (final entry in urlsData.entries) {
    for (final assetType in AssetTypeEnum.values) {
      if (isAssetOfType(entry.value, assetType)) {
        // Check if this is an audio asset
        if (assetType == AssetTypeEnum.audio) {
          hasAudioInJson = true;

          // Use switch expression for type-safe handling
          final modVisibility = modAudioPreferences[entryKey] ??
              AudioAssetVisibility.useGlobalSetting;

          final ignoreAudio = switch (modVisibility) {
            AudioAssetVisibility.alwaysShow => false,
            AudioAssetVisibility.alwaysHide => true,
            AudioAssetVisibility.useGlobalSetting => ignoreAudioGlobal,
          };

          if (ignoreAudio) {
            continue; // Skip adding to urlsByType
          }
        }

        urlsByType[assetType]!.add(entry.key);
      }
    }
  }

  // Build Asset objects with O(1) lookups
  final allAssets = <List<Asset>>[];

  for (final type in AssetTypeEnum.values) {
    final assetMap = switch (type) {
      AssetTypeEnum.assetBundle => assetBundles,
      AssetTypeEnum.audio => audio,
      AssetTypeEnum.image => images,
      AssetTypeEnum.model => models,
      AssetTypeEnum.pdf => pdf,
    };

    final assets = urlsByType[type]!.map((url) {
      final filepath = assetMap[assetUrlKey(url)];

      return Asset(
        url: url,
        fileExists: filepath != null,
        type: type,
        filePath: filepath,
      );
    }).toList();

    allAssets.add(assets);
  }

  final totalCount = allAssets.expand((list) => list).length;
  final existingFilesCount = allAssets
      .expand((list) => list)
      .where((asset) => asset.fileExists)
      .length;

  return (
    AssetLists(
      assetBundles: allAssets[0],
      audio: allAssets[1],
      images: allAssets[2],
      models: allAssets[3],
      pdf: allAssets[4],
    ),
    totalCount,
    existingFilesCount,
    hasAudioInJson,
  );
}

// Original URL extraction method
/* Map<String, String> _extractUrlsWithReversedKeysIsolate(dynamic data,
    [String? parentKey]) {
  Map<String, String> urls = {};

  if (data is Map) {
    data.forEach((key, value) {
      if (value is String && Uri.tryParse(value)?.hasAbsolutePath == true) {
        urls[value] = key;
      } else if (value is Map || value is List) {
        urls.addAll(_extractUrlsWithReversedKeysIsolate(value, key));
      }
    });
  } else if (data is List) {
    for (final item in data) {
      urls.addAll(_extractUrlsWithReversedKeysIsolate(item, parentKey ?? ''));
    }
  }

  return urls;
} */

/// The keys of the files that [updateUrlPrefixesFilesIsolate] can rename.
Set<String> filesToRename(
        Map<String, List<String>> assets, List<String> oldPrefixes) =>
    {
      for (final MapEntry(key: url, value: files) in assets.entries)
        if (_usable(oldPrefixes)
                .any((prefix) => url.startsWith(_asShown(prefix))))
          ...files.map(AssetRenamer.keyOf),
    };

Future<UpdateUrlPrefixesResult> updateUrlPrefixesFilesIsolate(
  UpdateUrlPrefixesParams params,
) async {
  final file = File(params.modJsonFilePath);
  final before = await file.readAsString();
  var jsonString = before;

  final prefixes = <String>[];
  for (final prefix in _usable(params.oldPrefixes)) {
    if (prefix.contains(_oldSteam) && params.newPrefix.contains(_newSteam)) {
      // The app shows these as the same URL, so there is no asset to go by.
      jsonString = jsonString.replaceAll(prefix, params.newPrefix);
    } else {
      prefixes.add(_asShown(prefix));
    }
  }
  final newUrls = <String, String>{};
  for (final url in params.assets.keys) {
    final prefix = prefixes.where(url.startsWith).firstOrNull;
    if (prefix != null) {
      newUrls[url] = url.replaceFirst(prefix, params.newPrefix);
    }
  }
  final replaced = replaceUrls(jsonString, prefixes, newUrls);
  jsonString = replaced.json;

  final isChanged = jsonString != before;
  if (isChanged) await replaceJsonFile(file, jsonString, mustParse: false);
  final urls = isChanged
      ? extractUrlsFromJsonString(jsonString).keys.toList()
      : const <String>[];

  // After the definition, so that no file loses its entry if writing fails.
  final failedRenames = <String, String>{};
  if (params.renameFile && replaced.urls.isNotEmpty) {
    final others = params.usedByOthers;
    // The entry can still have a link to the old file, for example an audio link
    // while audio is hidden.
    final renamer = AssetRenamer(
        others == null ? null : {...others, ...urls.map(assetUrlKey)});
    for (final url in replaced.urls) {
      for (final filePath in params.assets[url]!) {
        final reason = await renamer.rename(filePath, newUrls[url]!);
        if (reason != null) failedRenames[filePath] = reason;
      }
    }
  }

  return UpdateUrlPrefixesResult(
    updated: isChanged,
    jsonString: jsonString,
    urls: urls,
    failedRenames: failedRenames,
  );
}

/// An empty part, as after a | at the end, would fit every URL.
Iterable<String> _usable(List<String> prefixes) => prefixes
    .map((prefix) => prefix.trim())
    .where((prefix) => prefix.isNotEmpty);

/// Whether [url] can be in a definition. The game splits values at braces, and
/// the others would end the text or change it.
bool isUsableUrl(String url) => !url.contains(RegExp(r'["\\{}\x00-\x1f]'));

final _oldSteam = oldCloudUrl.substring(0, oldCloudUrl.length - 1);
final _newSteam =
    newSteamUserContentUrl.substring(0, newSteamUserContentUrl.length - 1);

/// The address that the app shows and uses for [url], see [_cleanUrls].
String _asShown(String url) => url.replaceFirst(_oldSteam, _newSteam);

/// Replaces whole URLs in a definition, also in its Lua scripts and in one pass,
/// so that nothing is replaced twice. [newUrls] is by the URL that the app shows.
/// Each of them begins with one of [starts]. Returns the URLs that it found.
({String json, Set<String> urls}) replaceUrls(
    String json, List<String> starts, Map<String, String> newUrls) {
  final found = <String>{};
  if (newUrls.isEmpty) return (json: json, urls: found);
  final forms = {
    for (final start in starts) ...[
      start,
      // The definition can still have the old Steam address.
      if (start.startsWith(_newSteam))
        start.replaceFirst(_newSteam, _oldSteam)
      else if (_newSteam.startsWith(start))
        _oldSteam,
    ],
  }.map(_withEscapes);
  // Not inside another URL. An escaped line break ends with a letter.
  final start = r'(?:(?<=\\[nrt])|(?<![\w.~:/?#@!$&*+%=-]))'
      '(?:${forms.join('|')})';
  const escapes = r'\\/|\\u[0-9a-fA-F]{4}';
  final value = RegExp('$start(?:[^"\\\\{}]|$escapes)*');
  // In other text, such as a script, the URL can also end before.
  final part =
      RegExp('$start(?:[^"\\\\{}\'<>\\s,;)\\]&]|&(?!quot;)|$escapes)*');

  String? newFor(String text) {
    final url = _asShown(unescapeUrl(text));
    final newUrl = newUrls[url];
    if (newUrl != null) found.add(url);
    return newUrl;
  }

  final result = json.replaceAllMapped(value, (match) {
    final text = match[0]!;
    final whole = newFor(text);
    if (whole != null) return whole;
    // Between quotes or languages, only the whole value counts.
    if (match.start == 0 || '"}'.contains(json[match.start - 1])) return text;
    return text.replaceAllMapped(
        part, (match) => newFor(match[0]!) ?? match[0]!);
  });
  return (json: result, urls: found);
}

/// A pattern for [text] that also takes the escapes in [unescapeUrl].
String _withEscapes(String text) => text.splitMapJoin(
      RegExp(r'[^\w.:-]'),
      onMatch: (match) {
        final char = match[0]!;
        final code = char.codeUnitAt(0).toRadixString(16).padLeft(4, '0');
        final hex = code.replaceAllMapped(
            RegExp('[a-f]'), (m) => '[${m[0]}${m[0]!.toUpperCase()}]');
        return '(?:${char == '/' ? r'\\?/' : RegExp.escape(char)}|\\\\u$hex)';
      },
      onNonMatch: RegExp.escape,
    );

final _urlEscape = RegExp(r'\\(?:/|u([0-9a-fA-F]{4}))');

/// JSON allows \/ and codes such as \u0026 in a URL.
String unescapeUrl(String url) => !url.contains(r'\')
    ? url
    : url.replaceAllMapped(
        _urlEscape,
        (match) => match[1] == null
            ? '/'
            : String.fromCharCode(int.parse(match[1]!, radix: 16)));

/// Gives asset files the name for a new URL. Never replaces a file, and leaves
/// one that is still in use in place.
class AssetRenamer {
  AssetRenamer(this._used);

  /// The keys of files that are still in use, or null if that isn't known. Then
  /// all of them count as used.
  final Set<String>? _used;

  /// The keys of the files by folder
  final _taken = <String, Set<String>>{};

  /// The part of a file name that [assetUrlKey] gives for a URL.
  static String keyOf(String file) =>
      assetStemKey(path.basenameWithoutExtension(file));

  /// Returns the reason if the file couldn't get the new name. Without a file,
  /// there is nothing to do.
  Future<String?> rename(String current, String newUrl) async {
    try {
      final file = File(current);
      if (!file.existsSync()) return null;

      final folder = file.parent;
      final newName = getFileNameFromURL(newUrl);
      final target =
          path.join(folder.path, '$newName${path.extension(current)}');
      final oldKey = keyOf(current), newKey = assetStemKey(newName);
      if (oldKey == newKey) {
        // Another spelling of the same name. Some systems see one file there.
        if (!File(target).existsSync() ||
            FileSystemEntity.identicalSync(current, target)) {
          await file.rename(target);
        }
        return null;
      }

      final taken = _taken[folder.path] ??= {
        for (final entry in folder.listSync())
          if (entry is File) keyOf(entry.path),
      };
      // The new URL has its file already, maybe with another extension.
      if (taken.contains(newKey)) return null;

      if (_used?.contains(oldKey) ?? true) {
        await copyFile(file, target);
      } else {
        await file.rename(target);
      }
      taken.add(newKey);
      return null;
    } catch (e) {
      return failureReason(e);
    }
  }
}

Future<String?> _getImageFilePathIsolate(
  String modDirectory,
  String fileName,
) async {
  String? imageFilePath;

  final imageWorkshopDir =
      path.join(path.dirname(modDirectory), '$fileName.png');
  final workshopDirFile = File(imageWorkshopDir);

  if (await workshopDirFile.exists()) {
    imageFilePath = imageWorkshopDir;
  } else {
    final imageThumbnailsDir =
        path.join(path.dirname(modDirectory), 'Thumbnails', '$fileName.png');
    final thumbnailsDirFile = File(imageThumbnailsDir);

    if (await thumbnailsDirFile.exists()) {
      imageFilePath = imageThumbnailsDir;
    }
  }

  return imageFilePath;
}

class InitialModsIsolateData {
  final List<String> jsonsPaths;
  final ModTypeEnum modType;

  /// Definitions that the scan saw a preview next to. This saves looking for
  /// it again. For all others, the file system decides.
  final Set<String> withPreview;

  InitialModsIsolateData({
    required this.jsonsPaths,
    required this.modType,
    this.withPreview = const {},
  });
}

/// An asynchronous call costs more than the read itself. Windows is different:
/// its first access to a new file can be slow, so there many wait at once. See
/// "Metadata reads" in docs/performance.md.
final _syncHeaders = !Platform.isWindows;

Future<List<InitialMod>> processInitialModsInIsolate(
  InitialModsIsolateData data,
) async {
  // Process files in parallel chunks within the isolate
  final chunkSize = 10;
  List<InitialMod> jsonListMods = [];

  for (int i = 0; i < data.jsonsPaths.length; i += chunkSize) {
    final chunk = data.jsonsPaths.skip(i).take(chunkSize).toList();

    // Process chunk in parallel
    final futures = chunk
        .map((jsonPath) => _processSingleFileOptimized(
            jsonPath, data.modType, data.withPreview.contains(jsonPath)))
        .toList();

    final results = await Future.wait(futures);
    jsonListMods.addAll(results.whereType<InitialMod>());
  }

  return jsonListMods;
}

Future<InitialMod?> _processSingleFileOptimized(
  String jsonPath,
  ModTypeEnum modType,
  bool hasPreview,
) async {
  final jsonFileName = path.basenameWithoutExtension(jsonPath);

  try {
    final initialModMetaData = await _extractInitialModMetadataFromFile(
        jsonPath, jsonFileName, modType);

    final saveName = initialModMetaData['saveName'] ??
        ''; // Non-null (fallback to jsonFileName)
    final dateTimeStamp = initialModMetaData['dateTimeStamp']; // Can be null

    final parentFolder = path.basename(path.dirname(jsonPath));
    final imageFilePath = hasPreview
        ? path.join(path.dirname(jsonPath), '$jsonFileName.png')
        : await _getImageFilePathIsolate(jsonPath, jsonFileName);
    final jsonFileStat = _syncHeaders
        ? File(jsonPath).statSync()
        : await File(jsonPath).stat();
    if (jsonFileStat.type != FileSystemEntityType.file) return null;

    return InitialMod(
      sizeBytes: jsonFileStat.size,
      revision:
          '${jsonFileStat.modified.microsecondsSinceEpoch}:${jsonFileStat.size}:${dateTimeStamp ?? ''}',
      modType: modType,
      jsonFilePath: jsonPath,
      parentFolderName: parentFolder,
      saveName: saveName.isNotEmpty ? saveName.trim() : jsonFileName,
      backupStatus: ExistingBackupStatusEnum.noBackup,
      createdAtTimestamp: createdSeconds(jsonPath, jsonFileStat),
      lastModifiedTimestamp:
          jsonFileStat.modified.microsecondsSinceEpoch ~/ 1000,
      dateTimeStamp: dateTimeStamp,
      jsonFileName: jsonFileName,
      imageFilePath: imageFilePath,
    );
  } catch (e) {
    return null;
  }
}

Future<Map<String, String?>> _extractInitialModMetadataFromFile(
  String jsonPath,
  String jsonFileName,
  ModTypeEnum modType,
) async {
  const chunkSize = 10;
  // Keep file opens concurrent even when first access to a new file is slow.
  final input = _syncHeaders
      ? File(jsonPath).openSync()
      : await File(jsonPath).open();
  try {
    final prefix = _syncHeaders ? input.readSync(1024) : await input.read(1024);
    final fixedName = modType == ModTypeEnum.savedObject ? jsonFileName : null;
    try {
      final chunk = const LineSplitter()
          .convert(utf8.decode(prefix))
          .take(chunkSize)
          .join('\n');
      final epoch = _epochRegex.firstMatch(chunk);
      // Digits at the boundary may continue. Date alone cannot be accepted
      // early because EpochTime takes precedence within the same ten lines.
      if (epoch != null && epoch.end < chunk.length) {
        final name = fixedName ?? _extractSaveNameFromString(chunk, modType);
        if (name != null) {
          return {'saveName': name, 'dateTimeStamp': epoch.group(1)};
        }
      }
    } on FormatException {
      // A UTF-8 character may straddle the prefix. Decode incrementally below.
    }

    String? saveName = fixedName;
    String? dateTimeStamp;
    await for (final chunk in _readFileInChunks(input, prefix, chunkSize)) {
      saveName ??= _extractSaveNameFromString(chunk, modType);
      dateTimeStamp ??= extractDateTimeStampFromString(chunk);
      if (saveName != null && dateTimeStamp != null) break;
    }
    return {
      'saveName': saveName ?? jsonFileName,
      'dateTimeStamp': dateTimeStamp,
    };
  } finally {
    _syncHeaders ? input.closeSync() : await input.close();
  }
}

Stream<String> _readFileInChunks(
    RandomAccessFile input, List<int> prefix, int linesPerChunk) async* {
  Stream<List<int>> bytes() async* {
    yield prefix;
    while (true) {
      final block = await input.read(64 * 1024);
      if (block.isEmpty) return;
      yield block;
    }
  }

  final lines = <String>[];
  int lineCount = 0;

  await for (final line in bytes()
      .transform(utf8.decoder)
      .transform(const LineSplitter())) {
    lines.add(line);
    lineCount++;

    // When we reach chunk size, yield the chunk and reset
    if (lineCount % linesPerChunk == 0) {
      yield lines.join('\n');
      lines.clear();
    }
  }

  // Yield any remaining lines
  if (lines.isNotEmpty) {
    yield lines.join('\n');
  }
}

String? _extractSaveNameFromString(String jsonString, ModTypeEnum modType) {
  final pattern =
      modType == ModTypeEnum.savedObject ? _nicknameRegex : _saveNameRegex;
  final name = pattern.firstMatch(jsonString)?.group(1);
  return name == null ? null : _decoded(name);
}

String? extractDateTimeStampFromString(String jsonString) {
  try {
    // First, check for "EpochTime": value pattern (numeric, already in Unix timestamp format)
    final epochMatch = _epochRegex.firstMatch(jsonString);
    if (epochMatch != null) {
      final epochValue = epochMatch.group(1);
      if (epochValue != null && epochValue.isNotEmpty) {
        return epochValue; // Already a Unix timestamp, return as-is
      }
    }

    // Fallback: Look for "Date":"value" pattern and convert to Unix timestamp
    final dateRegex = RegExp(r'"Date"\s*:\s*"([^"]*)"');
    final dateMatch = dateRegex.firstMatch(jsonString);
    if (dateMatch != null) {
      final dateValue = dateMatch.group(1);
      if (dateValue != null && dateValue.isNotEmpty) {
        return _dateTimeToUnixTimestampSync(dateValue);
      }
    }
  } catch (e) {
    debugPrint('extractDateTimeStampFromString error: $e');
  }

  return null;
}

String? _dateTimeToUnixTimestampSync(String dateValue) {
  try {
    DateFormat format;

    if (dateValue.toUpperCase().contains('AM') ||
        dateValue.toUpperCase().contains('PM')) {
      format = DateFormat('M/d/yyyy h:mm:ss a');
    } else {
      format = DateFormat('MM/dd/yyyy HH:mm:ss');
    }

    final dateTime = format.tryParse(dateValue);

    if (dateTime == null) {
      return null;
    }

    return (dateTime.millisecondsSinceEpoch ~/ 1000).toString();
  } catch (e) {
    return null;
  }
}

/// On drives without a Mac format, macOS keeps extra data of each file in a hidden
/// one next to it, such as `._Game.json`.
bool isMacCompanion(String file) => path.basename(file).startsWith('._');

typedef JsonScan = ({
  List<String> paths,
  Set<String> withPreview,
  List<String> warnings,
});

Future<JsonScan> getJsonFilesInDirectory({
  bool optional = false,
  bool recover = false,
  bool includeDisplaced = false,
  required String directoryPath,
  required List<String> ignoredSubfolders,
}) async {
  final List<String> jsonFilePaths = [];
  final previews = <String>{};
  final warnings = <String>[];
  final List<String> excludeFiles = [
    'WorkshopFileInfos.json',
    'SaveFileInfos.json'
  ];

  try {
    final directory = Directory(directoryPath);

    if (optional && !await directory.exists()) {
      if (await FileSystemEntity.isLink(directoryPath)) {
        warnings.add(appText.linkLeadsNowhere(directoryPath));
      }
      return (paths: jsonFilePaths, withPreview: const <String>{}, warnings: warnings);
    }

    // An error is about one folder. The others are still listed.
    final entities = directory.list(recursive: true).handleError(
          (Object error) =>
              warnings.add(appText.incompleteScanOf(directoryPath, error)),
          test: (error) => error is FileSystemException,
        );
    await for (final entity in entities) {
      if (isMacCompanion(entity.path)) continue;
      if (entity is Link) {
        // A folder that contains this link was listed already.
        if (await FileSystemEntity.type(entity.path) !=
            FileSystemEntityType.notFound) {
          continue;
        }
        // Its target is missing, for example on a drive that isn't connected. It
        // can be a folder full of entries.
        final parts = path.split(path.relative(entity.path, from: directoryPath));
        if (!entity.path.toLowerCase().endsWith('.png') &&
            !ignoredSubfolders.any(parts.contains)) {
          warnings.add(appText.linkLeadsNowhere(entity.path));
        }
        continue;
      }
      if (entity is File && entity.path.endsWith('.png')) {
        previews.add(path.normalize(entity.path));
        continue;
      }
      final pending = isDisplacedJson(entity.path);
      if (entity is File &&
          (pending || path.extension(entity.path).toLowerCase() == '.json')) {
        if (ignoredSubfolders.any((folder) {
          final relativePath = path.relative(entity.path, from: directoryPath);
          return path.split(path.dirname(relativePath)).contains(folder);
        })) {
          continue;
        }

        final fileName = path.basename(entity.path);
        if (excludeFiles.contains(fileName)) {
          continue;
        }

        if (pending && !recover) {
          // Without its definition, this is the entry.
          if (includeDisplaced &&
              !File(path.withoutExtension(entity.path)).existsSync()) {
            jsonFilePaths.add(path.normalize(entity.path));
          }
        } else if (pending) {
          try {
            final restored = await recoverJsonFile(entity);
            if (restored != null) jsonFilePaths.add(path.normalize(restored.path));
          } on FileSystemException catch (error) {
            warnings.add(appText.couldNotRecoverWorkshopFile(error));
          }
        } else {
          jsonFilePaths.add(path.normalize(entity.path));
        }
      }
    }
  } on FileSystemException catch (error) {
    warnings.add(appText.incompleteScanOf(directoryPath, error));
  }

  return (
    paths: recover ? jsonFilePaths.toSet().toList() : jsonFilePaths,
    withPreview: {
      for (final json in jsonFilePaths)
        if (previews.contains('${path.withoutExtension(json)}.png')) json,
    },
    warnings: warnings,
  );
}

/// Splits [mods] into at most [parts] lists that take about equally long to
/// read. Uses the size from the header, without reopening files.
List<List<InitialMod>> splitBySize(List<InitialMod> mods, int parts) {
  final lists = [for (var i = 0; i < parts; i++) <InitialMod>[]];
  final sizes = List.filled(parts, 0);
  final largestFirst = [...mods]
    ..sort((a, b) => b.sizeBytes.compareTo(a.sizeBytes));
  for (final mod in largestFirst) {
    var smallest = 0;
    for (var i = 1; i < parts; i++) {
      if (sizes[i] < sizes[smallest]) smallest = i;
    }
    lists[smallest].add(mod);
    // Opening a file costs about as much as reading this many bytes.
    sizes[smallest] += mod.sizeBytes + 16 * 1024;
  }
  return lists.where((list) => list.isNotEmpty).toList();
}
