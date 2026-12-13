const oldCloudUrl = 'http://cloud-3.steamusercontent.com/';
const newSteamUserContentUrl = 'https://steamusercontent-a.akamaihd.net/';

final _nonAlphanumericRegex = RegExp(r'[^a-zA-Z0-9]');

/// TTS filename stem. Keep the original casing when writing files.
String getFileNameFromURL(String url) =>
    url.replaceAll(_nonAlphanumericRegex, '');

final _legacy = getFileNameFromURL(oldCloudUrl).toLowerCase();
final _current = getFileNameFromURL(newSteamUserContentUrl).toLowerCase();

/// Comparison key within an asset directory. Never use as a filesystem path.
String assetStemKey(String stem) {
  final lower = stem.toLowerCase();
  return lower.startsWith(_legacy)
      ? _current + lower.substring(_legacy.length)
      : lower;
}

String assetUrlKey(String url) => assetStemKey(getFileNameFromURL(url));
