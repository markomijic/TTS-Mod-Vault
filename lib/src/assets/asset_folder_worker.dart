import 'dart:async' show Completer;
import 'dart:isolate';
import 'dart:typed_data' show Int32List;

import 'package:tts_mod_vault/src/assets/asset_file_map.dart'
    show AssetFileMap;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_urls.dart'
    show CachedUrls, assetTypeOfKey;
import 'package:tts_mod_vault/src/assets/folder_listing.dart'
    show listFileNames;

/// The files of one asset folder, and what each entry uses of them.
typedef AssetFolderResult = ({
  AssetFileMap files,

  /// For each entry, how many URLs it has of this type.
  Int32List used,

  /// How many of those have a file.
  Int32List existing,
});

/// A worker that lists one asset folder, and then looks for the assets of the
/// whole library in it.
///
/// It starts before the entries are known, so that both take place at once. The
/// list of files goes to the interface at the end, which costs nothing. Sending
/// it to other workers to look up assets there would copy it for each.
class AssetFolderWorker {
  AssetFolderWorker(AssetTypeEnum type, String folder) {
    _messages.handler = (Object? message) {
      switch (message) {
        case final SendPort inbox:
          _inbox.complete(inbox);
        case final AssetFolderResult result:
          _messages.close();
          _result.complete(result);
        case [final Object error, final Object? stack]:
          _fail(error, stack is String ? StackTrace.fromString(stack) : null);
        default: // It ended without a result.
          _fail(StateError('Listing $folder stopped'), null);
      }
    };
    // Callers may never ask, for example after an earlier error.
    _inbox.future.ignore();
    _result.future.ignore();
    Isolate.spawn(
      _work,
      (_messages.sendPort, type, folder),
      onError: _messages.sendPort,
      onExit: _messages.sendPort,
      debugName: type.label,
    ).then<void>((isolate) {
      _isolate = isolate;
      if (_cancelled) isolate.kill(priority: Isolate.beforeNextEvent);
    }, onError: _fail);
  }

  Isolate? _isolate;
  bool _cancelled = false;
  final _messages = RawReceivePort();
  final _inbox = Completer<SendPort>();
  final _result = Completer<AssetFolderResult>();

  void _fail(Object error, StackTrace? stack) {
    _messages.close();
    if (!_inbox.isCompleted) _inbox.completeError(error, stack);
    if (!_result.isCompleted) _result.completeError(error, stack);
  }

  /// Ends the worker if it still runs. A pending [find] then fails. A folder
  /// that is being listed is finished first, because an immediate end would
  /// leave it open.
  void cancel() {
    _cancelled = true;
    _isolate?.kill(priority: Isolate.beforeNextEvent);
  }

  /// Call this once, also without entries. The worker waits for it.
  Future<AssetFolderResult> find(List<CachedUrls> entries) async {
    (await _inbox.future).send(entries);
    return _result.future;
  }
}

Future<void> _work((SendPort, AssetTypeEnum, String) start) async {
  final (replies, type, folder) = start;
  final inbox = ReceivePort();
  replies.send(inbox.sendPort);
  final files = AssetFileMap.of(await listFileNames(folder));
  final entries = await inbox.first as List<CachedUrls>;
  final AssetFolderResult result = countAssets(type, files, entries);
  Isolate.exit(replies, result);
}

AssetFolderResult countAssets(
  AssetTypeEnum type,
  AssetFileMap files,
  List<CachedUrls> entries,
) {
  final used = Int32List(entries.length);
  final existing = Int32List(entries.length);
  for (final (index, urls) in entries.indexed) {
    urls.visit((name, from, to) {
      if (assetTypeOfKey(name) != type) return;
      used[index]++;
      if (files.hasFileForUrl(urls.text, from, to)) existing[index]++;
    });
  }
  return (files: files, used: used, existing: existing);
}
