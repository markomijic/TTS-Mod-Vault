import 'dart:convert' show utf8;
import 'dart:ffi';
import 'dart:io' show Directory, File, FileSystemEntity, Platform;
import 'dart:typed_data' show Uint8List;

import 'package:ffi/ffi.dart' show StringUtf8Pointer, malloc;
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/assets/asset_file_map.dart' show FolderNames;

/// The files directly in [folder]. Links to files count as files. A missing
/// folder has none.
///
/// Dart creates several objects for each file that it lists. With a million
/// files that takes longer than everything else, so macOS and Linux are asked
/// directly. Whatever that can't handle goes to Dart, which also reports errors.
Future<FolderNames> listFileNames(String folder) async {
  if (!Directory(folder).existsSync()) return FolderNames(folder);
  return (Platform.isWindows ? null : _listWithReaddir(folder)) ??
      await listFileNamesWithDart(folder);
}

Future<FolderNames> listFileNamesWithDart(String folder) async {
  final names = FolderNames(folder);
  await Directory(folder).list().forEach((entity) {
    if (entity is! File) return;
    final name = utf8.encode(p.basename(entity.path));
    names.add(name, 0, name.length);
  });
  return names;
}

typedef _Open = Pointer<Void> Function(Pointer<Uint8>);
typedef _Read = Pointer<Uint8> Function(Pointer<Void>);

/// Returns null if the folder couldn't be read to its end.
FolderNames? _listWithReaddir(String folder) {
  final mac = Platform.isMacOS;
  // Where `struct dirent` has the type and the name. Intel Macs have an older
  // struct under the plain function names.
  final (typeAt, nameAt) = mac ? (20, 21) : (18, 19);
  final suffix = Abi.current() == Abi.macosX64 ? r'$INODE64' : '';
  final system = DynamicLibrary.process();
  final open = system.lookupFunction<_Open, _Open>('opendir$suffix');
  final read = system.lookupFunction<_Read, _Read>('readdir$suffix');
  final close = system.lookupFunction<Int Function(Pointer<Void>),
      int Function(Pointer<Void>)>('closedir');
  final errorAt = system.lookupFunction<Pointer<Int> Function(),
      Pointer<Int> Function()>(mac ? '__error' : '__errno_location', isLeaf: true);

  final path = folder.toNativeUtf8();
  final Pointer<Void> directory;
  try {
    directory = open(path.cast());
  } finally {
    malloc.free(path);
  }
  if (directory == nullptr) return null;

  final names = FolderNames(folder);
  final name = Uint8List(1024);
  try {
    while (true) {
      // The end and an error both return null. Only an error sets errno.
      errorAt().value = 0;
      final entry = read(directory);
      if (entry == nullptr) return errorAt().value == 0 ? names : null;

      final type = entry[typeAt];
      if (type != _file && type != _link && type != _unknown) continue;
      var length = 0;
      for (var byte = entry[nameAt]; byte != 0; byte = entry[nameAt + length]) {
        if (length == name.length) return null;
        name[length++] = byte;
      }
      if (type != _file) {
        final path = p.join(folder,
            utf8.decode(Uint8List.sublistView(name, 0, length), allowMalformed: true));
        if (!FileSystemEntity.isFileSync(path)) continue;
      }
      names.add(name, 0, length);
    }
  } finally {
    close(directory);
  }
}

const _unknown = 0, _file = 8, _link = 10;
