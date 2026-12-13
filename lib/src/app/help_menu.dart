import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;
import 'package:tts_mod_vault/src/app/help/changelog.dart'
    show showChangelogDialog;
import 'package:tts_mod_vault/src/app/help/links.dart' show steamDiscussionUrl;
import 'package:tts_mod_vault/src/app/updates/release_check.dart'
    show checkForUpdatesOnGitHub;
import 'package:tts_mod_vault/src/app/updates/update_dialog.dart'
    show showDownloadLatestVersionDialog;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

class HelpMenu extends ConsumerWidget {
  const HelpMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStateProperty.all(Colors.white),
      ),
      menuChildren: <Widget>[
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          leadingIcon: Icon(Icons.update, color: Colors.black),
          child:
              Text('Check for updates', style: TextStyle(color: Colors.black)),
          onPressed: () async {
            final newTagVersion = await checkForUpdatesOnGitHub();

            if (newTagVersion.isNotEmpty) {
              final packageInfo = await PackageInfo.fromPlatform();
              final currentVersion = packageInfo.version;

              if (!context.mounted) return;

              await showDownloadLatestVersionDialog(
                  context, currentVersion, newTagVersion);
            } else {
              if (context.mounted) {
                showSnackBar(context, 'No new updates found');
              }
            }
          },
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          onPressed: () => showChangelogDialog(context),
          leadingIcon: Icon(Icons.article, color: Colors.black),
          child: Text('Changelog', style: TextStyle(color: Colors.black)),
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          leadingIcon: Icon(Icons.help_outline, color: Colors.black),
          child: Text('Help & Feedback', style: TextStyle(color: Colors.black)),
          onPressed: () async {
            final result = await openUrl(steamDiscussionUrl);
            if (!result && context.mounted) {
              showSnackBar(context, "Failed to open: $steamDiscussionUrl");
            }
          },
        ),
      ],
      builder: (
        BuildContext context,
        MenuController controller,
        Widget? child,
      ) {
        return ElevatedButton.icon(
          onPressed: () {
            if (controller.isOpen) {
              controller.close();
            } else {
              controller.open();
            }
          },
          label: Text('Help'),
          icon: Icon(Icons.help_outline),
        );
      },
    );
  }
}
