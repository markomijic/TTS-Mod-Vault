import 'dart:convert' show utf8;
import 'dart:typed_data' show Uint64List, Uint8List;

import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

const _quote = 0x22;
const _backslash = 0x5c;

/// The asset keys by their first byte.
final List<List<Uint8List>?> _keysByFirstByte = () {
  final table = List<List<Uint8List>?>.filled(256, null);
  for (final type in AssetTypeEnum.values) {
    for (final key in type.subtypes) {
      (table[key.codeUnitAt(0)] ??= []).add(utf8.encode(key));
    }
  }
  return table;
}();

/// Finds asset URLs in the bytes of a definition in one pass. This is much
/// faster than decoding the file and running a pattern over it, and that's most
/// of the work of a first load.
///
/// Returns the same as the pattern in `library_isolates.dart`, from URL to JSON
/// key. Returns null for a file it doesn't handle: one with other than ASCII
/// bytes in or next to a URL, or around the outer braces. Then use the pattern.
///
/// Throws a [FormatException] for text that isn't UTF-8, or isn't enclosed in
/// braces. That rejects obvious truncation without a full JSON parser.
Map<String, String>? scanAssetUrls(Uint8List bytes) {
  var first = 0;
  while (first < bytes.length && _isSpace(bytes[first])) {
    first++;
  }
  var last = bytes.length - 1;
  while (last > first && _isSpace(bytes[last])) {
    last--;
  }
  if (first < bytes.length && (bytes[first] >= 0x80 || bytes[last] >= 0x80)) {
    return null;
  }
  if (first >= bytes.length || bytes[first] != 0x7b || bytes[last] != 0x7d) {
    throw const FormatException('Expected a complete JSON object');
  }

  final urls = <String, String>{};
  final length = bytes.length;
  // All bytes together. Shows whether any was outside ASCII.
  var seen = 0;
  var inWords = 0;
  var i = 0;
  // Most of a definition is far from any quote, so look at eight bytes at once.
  final offset = bytes.offsetInBytes;
  final words = offset % 8 == 0
      ? bytes.buffer.asUint64List(offset, length ~/ 8)
      : Uint64List(0);
  while (i < length) {
    if (i % 8 == 0) {
      var at = i ~/ 8;
      while (at < words.length) {
        final word = words[at];
        // A byte is zero here where the word has a quote.
        final quotes = word ^ 0x2222222222222222;
        if ((quotes - 0x0101010101010101) & ~quotes & 0x8080808080808080 != 0) {
          break;
        }
        inWords |= word;
        at++;
      }
      i = at * 8;
      if (i >= length) break;
    }
    final byte = bytes[i++];
    seen |= byte;
    if (byte != _quote || i == length) continue;
    final keys = _keysByFirstByte[bytes[i]];
    if (keys == null) continue;

    for (final key in keys) {
      var at = _skipKey(bytes, i, key);
      if (at < 0) continue;
      // The key ends with a quote. Lua scripts escape it, sometimes repeatedly.
      at = _skipEscapedQuote(bytes, at);
      if (at < 0) break;
      at = _skipSpaces(bytes, at);
      if (at == length || bytes[at] != 0x3a) {
        if (at < length && bytes[at] >= 0x80) return null;
        break;
      }
      at = _skipSpaces(bytes, at + 1);
      if (at < length && bytes[at] >= 0x80) return null;
      at = _skipEscapedQuote(bytes, at);
      if (at < 0) break;
      final start = at;
      while (at < length && bytes[at] != _quote && bytes[at] != _backslash) {
        if (bytes[at] >= 0x80) return null;
        at++;
      }
      if (at > start) {
        urls[String.fromCharCodes(bytes, start, at)] =
            String.fromCharCodes(key);
      }
      // The closing quote may also open the next key.
      i = at;
      break;
    }
  }
  if (seen >= 0x80 || inWords & 0x8080808080808080 != 0) utf8.decode(bytes);
  return urls;
}

/// ASCII white space, as both `\s` and `trim` see it.
bool _isSpace(int byte) => byte == 0x20 || (byte >= 0x09 && byte <= 0x0d);

int _skipSpaces(Uint8List bytes, int at) {
  while (at < bytes.length && _isSpace(bytes[at])) {
    at++;
  }
  return at;
}

int _skipKey(Uint8List bytes, int at, Uint8List key) {
  if (at + key.length > bytes.length) return -1;
  for (var i = 1; i < key.length; i++) {
    if (bytes[at + i] != key[i]) return -1;
  }
  final end = at + key.length;
  if (end == bytes.length) return -1;
  return bytes[end] == _quote || bytes[end] == _backslash ? end : -1;
}

int _skipEscapedQuote(Uint8List bytes, int at) {
  while (at < bytes.length && bytes[at] == _backslash) {
    at++;
  }
  return at < bytes.length && bytes[at] == _quote ? at + 1 : -1;
}
