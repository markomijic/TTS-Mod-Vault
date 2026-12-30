import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/help/links.dart'
    show nexusModsDownloadPageUrl;
import 'package:tts_mod_vault/src/app/updates/release_check.dart'
    show currentVersion, getGitHubReleaseUrl, versionFromTag;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

Future<void> showDownloadLatestVersionDialog(
  BuildContext context,
  String releaseTag,
) async {
  final latestVersion = versionFromTag(releaseTag);
  final result = await showDialog<String>(
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          content: Text(appText.updateAvailable(currentVersion, latestVersion)),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop('cancel'),
              child: Text(appText.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop('nexusmods'),
              child: Text(appText.nexusMods),
            ),
            ElevatedButton(
              style: primaryButtonStyle,
              onPressed: () => Navigator.of(context).pop('github'),
              child: Text(appText.github),
            ),
          ],
        ),
      );
    },
  );

  switch (result) {
    case 'nexusmods':
      Future.delayed(kThemeChangeDuration, () async {
        final result = await openUrl(nexusModsDownloadPageUrl);
        if (!result && context.mounted) {
          showSnackBar(context, appText.failedToOpen(nexusModsDownloadPageUrl));
        }
      });
      break;

    case 'github':
      Future.delayed(kThemeChangeDuration, () async {
        final url = getGitHubReleaseUrl(releaseTag);
        final result = await openUrl(url);
        if (!result && context.mounted) {
          showSnackBar(context, appText.failedToOpen(url));
        }
      });
      break;

    case 'cancel':
    case null:
    default:
      break;
  }
}
