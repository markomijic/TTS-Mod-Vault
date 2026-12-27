import 'dart:ffi';
import 'dart:io' show FileStat, Platform;

import 'package:ffi/ffi.dart' show StringUtf8Pointer, calloc, malloc;
import 'package:path/path.dart' as p;

/// When the file at [path] was created, in seconds.
///
/// Dart only gives this on Windows, as [FileStat.changed]. Elsewhere, that is the
/// last change of any kind, such as a new name. Falls back to it if the disk or
/// an old Linux doesn't know more.
int createdSeconds(String path, FileStat stat) =>
    _created?.call(path) ?? stat.changed.millisecondsSinceEpoch ~/ 1000;

final int? Function(String path)? _created = () {
  try {
    if (Platform.isMacOS) return _createdOnMac();
    if (Platform.isLinux) return _createdOnLinux();
  } on ArgumentError {
    // The system function is missing.
  }
  return null;
}();

/// The time is in both structs at the same place.
const _createdAt = 80;

int? _ask(String path, bool Function(Pointer<Uint8> path, Pointer<Uint8>) ask) {
  final name = p.normalize(path).toNativeUtf8();
  final result = calloc<Uint8>(256);
  try {
    if (!ask(name.cast(), result)) return null;
    final seconds = (result + _createdAt).cast<Int64>().value;
    return seconds > 0 ? seconds : null;
  } finally {
    malloc.free(name);
    calloc.free(result);
  }
}

int? Function(String) _createdOnMac() {
  // Intel Macs have an older struct under the plain name.
  final suffix = Abi.current() == Abi.macosX64 ? r'$INODE64' : '';
  final stat = DynamicLibrary.process().lookupFunction<
      Int Function(Pointer<Uint8>, Pointer<Uint8>),
      int Function(Pointer<Uint8>, Pointer<Uint8>)>('stat$suffix');
  return (path) => _ask(path, (name, result) => stat(name, result) == 0);
}

int? Function(String) _createdOnLinux() {
  const currentFolder = -100, created = 0x800;
  final statx = DynamicLibrary.process().lookupFunction<
      Int Function(Int, Pointer<Uint8>, Int, UnsignedInt, Pointer<Uint8>),
      int Function(int, Pointer<Uint8>, int, int, Pointer<Uint8>)>('statx');
  return (path) => _ask(
      path,
      (name, result) =>
          statx(currentFolder, name, 0, created, result) == 0 &&
          // The disk may not have it.
          result.cast<Uint32>().value & created != 0);
}
