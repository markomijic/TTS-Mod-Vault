import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart';
import 'package:path/path.dart' as p;

/// A displaced original may be left behind if Windows could not finish
/// ReplaceFileW. Never replace a live JSON during startup.
Future<File?> recoverWorkshopJson(File previous) async {
  if (!RegExp(r'^\d+\.json\.vault-previous$')
      .hasMatch(p.basename(previous.path))) {
    return null;
  }
  final target = File(p.withoutExtension(previous.path));
  if (await FileSystemEntity.type(target.path, followLinks: false) !=
      FileSystemEntityType.notFound) {
    return null;
  }
  return previous.rename(target.path);
}

Future<void> replaceWorkshopJson(File target, String content) async {
  final stage = File('${target.path}.vault-stage');
  final previous = File('${target.path}.vault-previous');
  await stage.create(exclusive: true);
  try {
    await stage.writeAsString(content, flush: true);
    final staged = await stage.readAsString();
    if (staged != content || jsonDecode(staged) is! Map) {
      throw const FormatException('Incomplete Workshop JSON');
    }
    final type = await FileSystemEntity.type(target.path, followLinks: false);
    if (type != FileSystemEntityType.file &&
        type != FileSystemEntityType.notFound) {
      throw FileSystemException('Expected a regular file', target.path);
    }
    if (await FileSystemEntity.type(previous.path, followLinks: false) !=
        FileSystemEntityType.notFound) {
      throw FileSystemException(
          'Resolve previous Workshop installation before updating',
          previous.path);
    }
    if (!Platform.isWindows || type == FileSystemEntityType.notFound) {
      await stage.rename(target.path);
      return;
    }
    if (!_replaceWindows(target.path, stage.path, previous.path)) {
      await recoverWorkshopJson(previous);
      throw FileSystemException(
          'Windows could not replace Workshop JSON', target.path);
    }
    await _discard(previous);
  } catch (_) {
    await _discard(stage);
    rethrow;
  }
}

Future<void> _discard(File file) async {
  try {
    if (await file.exists()) await file.delete();
  } on FileSystemException {
    // Cleanup failure cannot undo an already completed replacement.
  }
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
          target.toNativeUtf16(allocator: arena),
          stage.toNativeUtf16(allocator: arena),
          previous.toNativeUtf16(allocator: arena),
          0,
          nullptr,
          nullptr) !=
      0);
}
