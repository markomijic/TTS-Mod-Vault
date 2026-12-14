import 'dart:convert' show json;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart' show appBuildName;
import 'package:http/http.dart' as http;
import 'package:pub_semver/pub_semver.dart' show Version;

const currentVersion = appBuildName ?? 'unknown';

String versionFromTag(String tag) =>
    tag.startsWith('v') || tag.startsWith('V') ? tag.substring(1) : tag;

String getGitHubReleaseUrl(String tag) =>
    'https://github.com/markomijic/TTS-Mod-Vault/releases/tag/$tag';

Version _releaseVersion(String text) {
  final parsed = Version.parse(text);
  // Validate the full tag first. Build metadata permits leading zeros and
  // does not affect release precedence, unlike pub's build ordering.
  final version = parsed.build.isEmpty
      ? parsed
      : Version.parse(text.split('+').first);
  if (version.canonicalizedVersion != version.toString()) {
    throw FormatException('Leading zero in numeric version component', text);
  }
  return version;
}

/// Returns the original GitHub tag so the download link matches it exactly.
Future<String> checkForUpdatesOnGitHub({
  String installed = currentVersion,
}) async {
  try {
    final current = _releaseVersion(installed);
    final response = await http.get(
      Uri.parse(
        'https://api.github.com/repos/markomijic/TTS-Mod-Vault/releases/latest',
      ),
    );
    if (response.statusCode != 200) return '';

    final tag = json.decode(response.body)['tag_name'];
    if (tag is String && _releaseVersion(versionFromTag(tag)) > current) {
      return tag;
    }
  } catch (e) {
    debugPrint('checkForUpdatesOnGitHub - error: $e');
  }
  return '';
}
