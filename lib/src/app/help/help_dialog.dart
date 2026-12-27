import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/app/help/changelog.dart'
    show showChangelogDialog;
import 'package:tts_mod_vault/src/app/help/links.dart'
    show kofiUrl, nexusModsDownloadPageUrl, steamDiscussionUrl;
import 'package:tts_mod_vault/src/app/updates/release_check.dart'
    show currentVersion;
import 'package:tts_mod_vault/src/app/updates/update_dialog.dart'
    show showDownloadLatestVersionDialog;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

Future<void> showHelpDialog(
    BuildContext context, Future<String?> Function() checkForUpdates) async {
  await showDialog<void>(
    context: context,
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: AlertDialog(
          title: Text(
            appText.versionTitle(currentVersion),
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          content: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                _HelpListTile(
                  icon: Icons.forum_outlined,
                  title: appText.helpFeedback,
                  onTap: () async {
                    final result = await openUrl(steamDiscussionUrl);
                    if (!result && context.mounted) {
                      showSnackBar(
                          context, appText.failedToOpen(steamDiscussionUrl));
                      Navigator.of(context).pop();
                    }
                  },
                ),
                _HelpListTile(
                  icon: Icons.update,
                  title: appText.checkForUpdates,
                  onTap: () async {
                    final String? releaseTag;
                    try {
                      releaseTag = await checkForUpdates();
                    } catch (error) {
                      if (context.mounted) {
                        showSnackBar(
                          context,
                          appText.couldNotCheckForUpdates(failureReason(error)),
                        );
                        Navigator.of(context).pop();
                      }
                      return;
                    }
                    if (releaseTag == null) return;

                    if (releaseTag.isNotEmpty) {
                      if (!context.mounted) return;

                      await showDownloadLatestVersionDialog(context, releaseTag);
                    } else {
                      if (context.mounted) {
                        showSnackBar(context, appText.noNewUpdatesFound);
                        Navigator.of(context).pop();
                      }
                    }
                  },
                ),
                _HelpListTile(
                  icon: Icons.article_outlined,
                  title: appText.changelog,
                  onTap: () {
                    showChangelogDialog(context);
                  },
                ),
                _HelpListTile(
                  icon: Icons.thumb_up_outlined,
                  title: appText.endorseOnNexusmods,
                  onTap: () async {
                    final result = await openUrl(nexusModsDownloadPageUrl);
                    if (!result && context.mounted) {
                      showSnackBar(
                        context,
                        appText.failedToOpen(nexusModsDownloadPageUrl),
                      );
                      Navigator.of(context).pop();
                    }
                  },
                ),
                _HelpListTile(
                  icon: Icons.favorite,
                  title: appText.supportOnKoFi,
                  onTap: () async {
                    final result = await openUrl(kofiUrl);
                    if (!result && context.mounted) {
                      showSnackBar(context, appText.failedToOpen(kofiUrl));
                      Navigator.of(context).pop();
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(appText.close),
            ),
          ],
        ),
      );
    },
  );
}

class _HelpListTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _HelpListTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      onTap: onTap,
      dense: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
