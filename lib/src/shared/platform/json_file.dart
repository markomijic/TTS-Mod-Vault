import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'package:crypto/crypto.dart' show sha256;
import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/shared/platform/created_time.dart'
    show createdSeconds;

const _previous = '.vault-previous';

bool isDisplacedJson(String path) =>
    path.toLowerCase().endsWith('.json$_previous');

/// Where the new content of [target] is until it is complete. Short, because
/// file names have a limit.
File stageOf(File target) {
  final name = utf8.encode(p.basename(target.path).toLowerCase());
  return File(p.join(p.dirname(target.path),
      '.vault-stage-${'${sha256.convert(name)}'.substring(0, 16)}'));
}

/// A displaced original may be left behind if Windows could not finish
/// ReplaceFileW. Never replace a live JSON during startup.
Future<File?> recoverJsonFile(File previous) async {
  if (!isDisplacedJson(previous.path)) return null;
  final target = File(p.withoutExtension(previous.path));
  if (await FileSystemEntity.type(target.path, followLinks: false) !=
      FileSystemEntityType.notFound) {
    return null;
  }
  return previous.rename(target.path);
}

/// Replaces a definition, or creates it. After a crash or with a full disk, the
/// old one is still complete.
///
/// [mustParse] also refuses content that isn't a complete JSON object. An edit
/// goes without that, because the game may accept more than this parser.
Future<void> replaceJsonFile(File target, String content,
    {bool mustParse = true}) async {
  if (await FileSystemEntity.isLink(target.path)) {
    target = File(await target.resolveSymbolicLinks());
  }
  final stage = stageOf(target);
  final previous = File('${target.path}$_previous');
  // Left from an update that was interrupted. The original is still in place.
  if (await FileSystemEntity.type(stage.path, followLinks: false) ==
      FileSystemEntityType.file) {
    await stage.delete();
  }
  await stage.create(exclusive: true);
  try {
    await stage.writeAsString(content, flush: true);
    final staged = await stage.readAsString();
    if (staged != content || mustParse && jsonDecode(staged) is! Map) {
      throw FormatException(appText.incompleteWorkshopJson);
    }
    final type = await FileSystemEntity.type(target.path, followLinks: false);
    if (type != FileSystemEntityType.file &&
        type != FileSystemEntityType.notFound) {
      throw FileSystemException(appText.expectedARegularFile, target.path);
    }
    // Replacing would ignore that a file is read-only. An edit respects that.
    if (type == FileSystemEntityType.file && !mustParse) {
      await (await target.open(mode: FileMode.append)).close();
    }
    if (await FileSystemEntity.type(previous.path, followLinks: false) !=
        FileSystemEntityType.notFound) {
      // With a complete file in place, this is only the version before it.
      if (!await _isComplete(target)) {
        throw FileSystemException(
            appText.workshopInstallUnresolved, previous.path);
      }
      await previous.delete();
    }
    if (!Platform.isWindows && type == FileSystemEntityType.file) {
      await _copyMode(target, stage);
      if (Platform.isMacOS) await _copyCreated(target, stage);
    }
    if (!Platform.isWindows || type == FileSystemEntityType.notFound) {
      await stage.rename(target.path);
      return;
    }
    if (!_replaceWindows(target.path, stage.path, previous.path)) {
      await recoverJsonFile(previous);
      throw FileSystemException(
          appText.workshopJsonNotReplaced, target.path);
    }
    await _discard(previous);
  } catch (_) {
    await _discard(stage);
    rethrow;
  }
}

/// A mod isn't new because it changed. On a Mac, a file that was modified before
/// it was created counts as created then. Linux has no way to set this.
Future<void> _copyCreated(File from, File to) async {
  final created = createdSeconds(from.path, await from.stat());
  try {
    await to
        .setLastModified(DateTime.fromMillisecondsSinceEpoch(created * 1000));
    await to.setLastModified(DateTime.now());
  } on FileSystemException {
    // Not every disk allows that, and the content matters more.
  }
}

/// Gives [to] the permissions of [from]. Without them, it has the usual ones.
Future<void> _copyMode(File from, File to) async {
  final mode = (await from.stat()).mode & 0x1ff;
  if ((await to.stat()).mode & 0x1ff == mode) return;
  try {
    await Process.run('chmod', [mode.toRadixString(8), to.path]);
  } on ProcessException {
    // The content matters more.
  }
}

/// Copies [source] to [target], which only appears when it is complete.
Future<void> copyFile(File source, String target) async {
  final temp = await Directory(p.dirname(target)).createTemp('.vault-copy-');
  try {
    final part = await source.copy(p.join(temp.path, 'part'));
    await part.rename(target);
  } finally {
    try {
      await temp.delete(recursive: true);
    } on FileSystemException {
      // The copy is what counts.
    }
  }
}

Future<bool> _isComplete(File file) async {
  try {
    return jsonDecode(await file.readAsString()) is Map;
  } on FormatException {
    return false;
  } on FileSystemException {
    return false;
  }
}

Future<void> _discard(File file) async {
  try {
    if (await file.exists()) await file.delete();
  } on FileSystemException {
    // Cleanup failure cannot undo an already completed replacement.
  }
}

/// Windows functions only take paths of up to 259 characters without this prefix.
/// Dart does the same for its own.
String longWindowsPath(String path) {
  final full = p.windows.normalize(p.windows.absolute(path));
  if (full.length < 248 || full.startsWith(r'\\?\')) return path;
  return full.startsWith(r'\\')
      ? '\\\\?\\UNC\\${full.substring(2)}'
      : '\\\\?\\$full';
}

// ReplaceFileW preserves creation time and retains the original under a
// separate name until the replacement succeeds.
bool _replaceWindows(String target, String stage, String previous) {
  final replace = DynamicLibrary.open('kernel32.dll').lookupFunction<
      Int32 Function(Pointer<Utf16>, Pointer<Utf16>, Pointer<Utf16>, Uint32,
          Pointer<Void>, Pointer<Void>),
      int Function(Pointer<Utf16>, Pointer<Utf16>, Pointer<Utf16>, int,
          Pointer<Void>, Pointer<Void>)>('ReplaceFileW');
  return using((arena) =>
      replace(
          longWindowsPath(target).toNativeUtf16(allocator: arena),
          longWindowsPath(stage).toNativeUtf16(allocator: arena),
          longWindowsPath(previous).toNativeUtf16(allocator: arena),
          0,
          nullptr,
          nullptr) !=
      0);
}
