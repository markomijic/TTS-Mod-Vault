import 'dart:convert' show utf8;
import 'dart:math' show max;
import 'dart:typed_data' show Uint8List;

import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/assets/asset_urls.dart' show addRole;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

const _quote = 0x22;
const _backslash = 0x5c;

/// The asset keys by their first byte.
final List<List<(Uint8List, String)>?> _keysByFirstByte = () {
  final table = List<List<(Uint8List, String)>?>.filled(256, null);
  for (final type in AssetTypeEnum.values) {
    for (final key in type.subtypes) {
      assert(key.startsWith(RegExp('[A-Z]')), 'The scan only finds these');
      (table[key.codeUnitAt(0)] ??= []).add((utf8.encode(key), key));
    }
  }
  return table;
}();

/// One for each byte that an asset key can start with. Faster than the above.
final _isFirstByte = Uint8List.fromList(
    [for (final keys in _keysByFirstByte) keys == null ? 0 : 1]);

/// Finds asset URLs in the bytes of a definition in one pass. This is much
/// faster than decoding the file and running a pattern over it, and every load
/// does it for the whole library.
///
/// Returns the same as the pattern in `library_isolates.dart`, from URL to JSON
/// key. Returns null for a file it doesn't handle: one with other than ASCII
/// bytes or an escape in or next to a URL, or with other than ASCII bytes around
/// the outer braces. Then use the pattern.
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
    throw FormatException(appText.expectedACompleteJsonObject);
  }

  final urls = <String, String>{};
  final length = bytes.length;
  // All bytes together. Shows whether any was outside ASCII.
  var seen = 0;
  // Where to go on. A value that was read is before it.
  var next = 0;

  // Eight bytes at once, because only a quote before a capital letter matters.
  // That's how all asset keys start.
  final offset = bytes.offsetInBytes;
  final words = offset % 8 == 0
      ? bytes.buffer.asUint64List(offset, length ~/ 8)
      : Uint8List(0).buffer.asUint64List();
  final isFirst = _isFirstByte;
  var quoteBefore = 0;
  for (var at = 0; at < words.length; at++) {
    final word = words[at];
    seen |= word;
    // The highest bit of each byte that is a quote, and only of those.
    final others = word ^ 0x2222222222222222;
    final quotes = ~(((others & 0x7f7f7f7f7f7f7f7f) + 0x7f7f7f7f7f7f7f7f) |
        others |
        0x7f7f7f7f7f7f7f7f);
    if (quotes | quoteBefore == 0) continue;
    // The same for each byte after a quote that is between 0x40 and 0x5f. Later
    // bytes are higher in the word on every system that the Vault runs on.
    var starts = (quotes << 8 | quoteBefore) &
        (word << 1) &
        ~(word << 2) &
        ~word;
    quoteBefore = quotes >>> 56;
    while (starts != 0) {
      // The lowest bit that is set. For the highest of all, the length of the
      // negative number is 63 instead of 64, which makes no difference here.
      final start = at * 8 + (((starts & -starts).bitLength - 1) >> 3);
      starts &= starts - 1;
      if (start <= next || isFirst[bytes[start]] == 0) continue;
      next = _readValue(bytes, start, urls);
      if (next < 0) return null;
    }
  }
  // The rest, and a quote at the end of the last word.
  for (var at = max(words.length * 8 - 1, 0); at < length; at++) {
    seen |= bytes[at];
    if (bytes[at] != _quote || at < next || at + 1 == length) continue;
    next = _readValue(bytes, at + 1, urls);
    if (next < 0) return null;
  }
  if (seen & 0x8080808080808080 != 0) utf8.decode(bytes);
  return urls;
}

/// Adds the URL if an asset key starts at [start], just after a quote. Returns
/// where to go on, or -1 for text that needs the pattern.
int _readValue(Uint8List bytes, int start, Map<String, String> urls) {
  final keys = _keysByFirstByte[bytes[start]];
  if (keys == null) return start;
  final length = bytes.length;
  for (final (key, name) in keys) {
    var at = _skipKey(bytes, start, key);
    if (at < 0) continue;
    // The key ends with a quote. Lua scripts escape it, sometimes repeatedly.
    at = _skipEscapedQuote(bytes, at);
    if (at < 0) return start;
    at = _skipSpaces(bytes, at);
    if (at == length || bytes[at] != 0x3a) {
      return at < length && bytes[at] >= 0x80 ? -1 : start;
    }
    at = _skipSpaces(bytes, at + 1);
    if (at < length && bytes[at] >= 0x80) return -1;
    at = _skipEscapedQuote(bytes, at);
    if (at < 0) return start;
    final from = at;
    while (at < length && bytes[at] != _quote && bytes[at] != _backslash) {
      if (bytes[at] >= 0x80) return -1;
      at++;
    }
    // An escaped slash or a code, which the URL goes on after.
    if (at + 1 < length &&
        bytes[at] == _backslash &&
        (bytes[at + 1] == 0x2f || bytes[at + 1] == 0x75)) {
      return -1;
    }
    if (at > from) {
      urls.update(
        String.fromCharCodes(bytes, from, at),
        (role) => addRole(role, name),
        ifAbsent: () => name,
      );
    }
    // The closing quote may also open the next key.
    return at;
  }
  return start;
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
