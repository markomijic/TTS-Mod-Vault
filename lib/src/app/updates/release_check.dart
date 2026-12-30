import 'dart:convert' show json;

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart' show appBuildName;
import 'package:dio/dio.dart' show Dio, Options;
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

/// Returns the original GitHub tag so the download link matches it exactly, or
/// an empty text if there is nothing newer. Throws if GitHub can't be asked.
Future<String> checkForUpdatesOnGitHub({
  required Dio dio,
  String installed = currentVersion,
}) async {
  final response = await dio.get<String>(
    'https://api.github.com/repos/markomijic/TTS-Mod-Vault/releases/latest',
    options: Options(receiveTimeout: const Duration(seconds: 15)),
  );
  // A page to log in to a network can come instead.
  final release = json.decode(response.data ?? '');
  if (release is! Map) throw const FormatException('Not a release');
  final tag = release['tag_name'];
  try {
    final current = _releaseVersion(installed);
    if (tag is String && _releaseVersion(versionFromTag(tag)) > current) {
      return tag;
    }
  } on FormatException catch (e) {
    debugPrint('checkForUpdatesOnGitHub - not a version: $e');
  }
  return '';
}
