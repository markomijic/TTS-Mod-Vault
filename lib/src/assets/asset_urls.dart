import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

/// The asset URLs of one entry as text: `MeshURL"61"https://…URL"58"https://…`.
/// The number is the length of the URL, so that readers can skip it.
///
/// A library has over a million URLs. As one text for each entry they load
/// from the cache quickly, and workers can read them without copying them.
String packAssetUrls(Map<String, String> urls) {
  final packed = StringBuffer();
  for (final MapEntry(key: url, value: name) in urls.entries) {
    if (name.contains('"')) {
      throw ArgumentError.value(name, 'urls', 'JSON key with a quote');
    }
    packed
      ..write(name)
      ..write('"')
      ..write(url.length)
      ..write('"')
      ..write(url);
  }
  return packed.toString();
}

/// The opposite of [packAssetUrls]. Starts reading [packed] at [start].
Map<String, String> unpackAssetUrls(String packed, [int start = 0]) {
  final urls = <String, String>{};
  visitAssetUrls(packed, start, (name, from, to) {
    urls[packed.substring(from, to)] = name;
  });
  return urls;
}

/// Calls [visit] with the JSON key and the position of each URL, in order.
void visitAssetUrls(
  String packed,
  int start,
  void Function(String name, int from, int to) visit,
) {
  const quote = 0x22;
  // Most URLs have the same key as one of the last two, as with models and
  // their images. This avoids creating it again.
  var name = '', previous = '';
  bool isNext(String name) =>
      name.isNotEmpty &&
      packed.startsWith(name, start) &&
      packed.codeUnitAt(start + name.length) == quote;

  while (start < packed.length) {
    if (!isNext(name)) {
      final next = isNext(previous)
          ? previous
          : packed.substring(start, packed.indexOf('"', start));
      previous = name;
      name = next;
    }
    start += name.length + 1;
    var length = 0;
    for (var digit = packed.codeUnitAt(start++);
        digit != quote;
        digit = packed.codeUnitAt(start++)) {
      length = length * 10 + digit - 0x30;
    }
    visit(name, start, start + length);
    start += length;
  }
}

final _typeByKey = {
  for (final type in AssetTypeEnum.values)
    for (final key in type.subtypes) key: type,
};

/// The asset type for a JSON key such as `MeshURL`.
AssetTypeEnum? assetTypeOfKey(String key) => _typeByKey[key];

/// One cache entry: the revision of the file it came from, then its URLs.
///
/// Both are in one value, so that no URLs can be taken for those of another
/// revision after an interrupted write. A revision contains no quote.
extension type CachedUrls(String text) {
  factory CachedUrls.of(String revision, Map<String, String> urls) =>
      CachedUrls('$revision"${packAssetUrls(urls)}');

  bool isFor(String revision) =>
      text.startsWith(revision) &&
      text.length > revision.length &&
      text.codeUnitAt(revision.length) == 0x22;

  int get _start => text.indexOf('"') + 1;

  String get revision => text.substring(0, _start - 1);

  Map<String, String> toMap() => unpackAssetUrls(text, _start);

  void visit(void Function(String name, int from, int to) visit) =>
      visitAssetUrls(text, _start, visit);
}
