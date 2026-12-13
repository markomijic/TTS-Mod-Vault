import 'dart:convert' show json;

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;

String getGitHubReleaseUrl(String newTagVersion) {
  return "https://github.com/markomijic/TTS-Mod-Vault/releases/tag/v$newTagVersion";
}

Future<String> checkForUpdatesOnGitHub() async {
  try {
    final response = await http.get(
      Uri.parse(
        'https://api.github.com/repos/markomijic/TTS-Mod-Vault/releases/latest',
      ),
    );

    // For private repository
    /* final response = await http.get(
      Uri.parse(
          'https://api.github.com/repos/markomijic/TTS-Mod-Vault/releases/latest'),
      headers: {
        'Authorization': 'Bearer TOKEN_HERE',
        'Accept': 'application/vnd.github+json',
      },
    ); */

    debugPrint("checkForUpdatesOnGitHub - code: ${response.statusCode}");

    if (response.statusCode == 200) {
      final release = json.decode(response.body);
      final latestVersion = release['tag_name'].replaceAll('v', '');

      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion = packageInfo.version;

      if (_checkIfLatestVersionIsNewer(currentVersion, latestVersion)) {
        return latestVersion;
      }
    }
  } catch (e) {
    debugPrint("checkForUpdatesOnGitHub - error: $e");
  }

  return "";
}

bool _checkIfLatestVersionIsNewer(String current, String latest) {
  debugPrint(
    "_checkIfLatestVersionIsNewer - current: $current, latest: $latest",
  );

  List<int> currentParts = current.split('.').map(int.parse).toList();
  List<int> latestParts = latest.split('.').map(int.parse).toList();

  debugPrint(
    "_checkIfLatestVersionIsNewer - currentParts: $currentParts, latestParts: $latestParts",
  );

  for (int i = 0; i < 3; i++) {
    if (latestParts[i] > currentParts[i]) return true;
    if (latestParts[i] < currentParts[i]) return false;
  }
  return false;
}
