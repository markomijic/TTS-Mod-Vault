import 'dart:async' show Completer;
import 'dart:io' show FileSystemException;
import 'dart:isolate';
import 'dart:typed_data' show Int32List;

import 'package:tts_mod_vault/src/assets/asset_file_map.dart'
    show AssetFileMap;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_urls.dart'
    show EntryUrls, assetTypeOfKey;
import 'package:tts_mod_vault/src/assets/folder_listing.dart'
    show listFileNames;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;

/// The files of one asset folder, and what each entry uses of them.
typedef AssetFolderResult = ({
  AssetFileMap files,

  /// For each entry in the order of [AssetFolderWorker.add], how many URLs it has of this type.
  Int32List used,

  /// How many of those have a file.
  Int32List existing,

  /// Why the folder couldn't be listed. Then no file is known.
  String? failure,
});

/// A worker that lists one asset folder, and then looks for the assets of the
/// whole library in it.
///
/// It starts before the entries are known, and gets them in parts while others
/// are still being read, so that all of that takes place at once. The list of
/// files goes to the interface at the end, which costs nothing. Sending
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
          _fail(StateError(appText.folderListingStopped(folder)), null);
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
      debugName: type.folderName,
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

  /// Ends the worker if it still runs. A pending [finish] then fails. A folder
  /// that is being listed is finished first, because an immediate end would
  /// leave it open.
  void cancel() {
    _cancelled = true;
    _isolate?.kill(priority: Isolate.beforeNextEvent);
  }

  void add(List<EntryUrls> entries) => _send(entries);

  /// The result for all entries. Call this once, also without entries. The
  /// worker waits for it.
  Future<AssetFolderResult> finish() {
    _send(null);
    return _result.future;
  }

  // An error also ends up in the result.
  void _send(List<EntryUrls>? message) =>
      _inbox.future.then((inbox) => inbox.send(message)).ignore();
}

Future<void> _work((SendPort, AssetTypeEnum, String) start) async {
  final (replies, type, folder) = start;
  final inbox = ReceivePort();
  replies.send(inbox.sendPort);
  var files = AssetFileMap.empty();
  String? failure;
  try {
    files = AssetFileMap.of(await listFileNames(folder));
  } on FileSystemException catch (error) {
    // The library is still of use without this folder.
    failure = failureReason(error);
  }
  final used = <int>[], existing = <int>[];
  await for (final entries in inbox) {
    if (entries == null) break;
    for (final urls in entries as List<EntryUrls>) {
      final counts = _countAssets(type, files, urls);
      used.add(counts.used);
      existing.add(counts.existing);
    }
  }
  final AssetFolderResult result = (
    files: files,
    used: Int32List.fromList(used),
    existing: Int32List.fromList(existing),
    failure: failure,
  );
  Isolate.exit(replies, result);
}

({int used, int existing}) _countAssets(
    AssetTypeEnum type, AssetFileMap files, EntryUrls urls) {
  var used = 0, existing = 0;
  urls.visit((name, from, to) {
    if (assetTypeOfKey(name) != type) return;
    used++;
    if (files.hasFileForUrl(urls.text, from, to)) existing++;
  });
  return (used: used, existing: existing);
}
