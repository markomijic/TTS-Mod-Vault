import 'dart:ffi';
import 'dart:io' show Platform;

import 'package:ffi/ffi.dart' show StringUtf16Pointer, Utf16, Utf16Pointer, calloc, malloc;

/// Marks of all scripts, and the parts of Korean letters.
final _parts = RegExp(r'[\p{M}\u1100-\u11ff]', unicode: true);

/// [text] with each letter and its accents as one character where there is one.
///
/// Older Mac disks (HFS+), which are common for backups, give back every name with
/// separate accents. Then it isn't equal to the name in a definition. Other
/// systems and disks leave names alone, so they need nothing.
String composed(String text) {
  if (!Platform.isMacOS || !_parts.hasMatch(text)) return text;
  const formC = 2;
  final units = text.toNativeUtf16();
  final string = _create(nullptr, 0);
  try {
    _append(string, units.cast(), text.length);
    _normalize(string, formC);
    final count = _length(string);
    final range = calloc<_Range>();
    final result = calloc<Uint16>(count + 1);
    try {
      range.ref.length = count;
      _read(string, range.ref, result);
      return result.cast<Utf16>().toDartString(length: count);
    } finally {
      calloc.free(range);
      calloc.free(result);
    }
  } finally {
    _release(string);
    malloc.free(units);
  }
}

final _library = DynamicLibrary.open(
    '/System/Library/Frameworks/CoreFoundation.framework/CoreFoundation');
final _create = _library.lookupFunction<
    Pointer<Void> Function(Pointer<Void>, Long),
    Pointer<Void> Function(Pointer<Void>, int)>('CFStringCreateMutable');
final _append = _library.lookupFunction<
    Void Function(Pointer<Void>, Pointer<Uint16>, Long),
    void Function(
        Pointer<Void>, Pointer<Uint16>, int)>('CFStringAppendCharacters');
final _normalize = _library.lookupFunction<Void Function(Pointer<Void>, Long),
    void Function(Pointer<Void>, int)>('CFStringNormalize');
final _length = _library.lookupFunction<Long Function(Pointer<Void>),
    int Function(Pointer<Void>)>('CFStringGetLength');
final _read = _library.lookupFunction<
    Void Function(Pointer<Void>, _Range, Pointer<Uint16>),
    void Function(
        Pointer<Void>, _Range, Pointer<Uint16>)>('CFStringGetCharacters');
final _release = _library.lookupFunction<Void Function(Pointer<Void>),
    void Function(Pointer<Void>)>('CFRelease');

final class _Range extends Struct {
  @Long()
  external int location;

  @Long()
  external int length;
}
