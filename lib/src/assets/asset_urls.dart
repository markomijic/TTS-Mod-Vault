import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;

/// The asset URLs of one entry as text: `MeshURL"61"https://…URL"58"https://…`.
/// The number is the length of the URL, so that readers can skip it.
///
/// A large library has over a million URLs. As one text for each entry they need
/// little memory, and workers can read them without copying them.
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

/// Whether a URL with this [role] is an asset of [type]. The role is a JSON key
/// such as `MeshURL`, or several of them from [addRole].
bool isAssetOfType(String role, AssetTypeEnum type) {
  final only = _typeByKey[role];
  return only != null
      ? only == type
      : role.contains(',') &&
          role.split(',').any((key) => _typeByKey[key] == type);
}

/// Adds the JSON key or keys in [added] to the ones that a URL has already. An
/// entry can use one URL as a model and as an image, which are two files. For
/// each type, the last key counts.
String addRole(String? role, String added) {
  if (role == null || role == added) return added;
  final keys = {
    for (final key in [...role.split(','), ...added.split(',')])
      _typeByKey[key]: key,
  };
  return keys.values.join(',');
}

/// The revision of a definition, then its asset URLs. The revision is empty for
/// URLs that didn't come from the file as it was scanned. It contains no quote.
extension type EntryUrls(String text) {
  factory EntryUrls.of(String revision, Map<String, String> urls) =>
      EntryUrls('$revision"${packAssetUrls(urls)}');

  int get _start => text.indexOf('"') + 1;

  String get revision => text.substring(0, _start - 1);

  Map<String, String> toMap() => unpackAssetUrls(text, _start);

  void visit(void Function(String name, int from, int to) visit) =>
      visitAssetUrls(text, _start, visit);
}
