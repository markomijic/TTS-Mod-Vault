import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/app/help/changelog.dart'
    show showChangelogDialog;
import 'package:tts_mod_vault/src/app/help/links.dart' show steamDiscussionUrl;
import 'package:tts_mod_vault/src/app/updates/startup_update.dart'
    show updateChecksProvider;
import 'package:tts_mod_vault/src/app/updates/update_dialog.dart'
    show showDownloadLatestVersionDialog;
import 'package:tts_mod_vault/src/shared/platform/url_launcher.dart'
    show openUrl;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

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
          child: Text(
            appText.checkForUpdates,
            style: TextStyle(color: Colors.black),
          ),
          onPressed: () async {
            final releaseTag =
                await ref.read(updateChecksProvider.notifier).manual();

            if (!context.mounted || releaseTag == null) return;
            if (releaseTag.isNotEmpty) {
              await showDownloadLatestVersionDialog(context, releaseTag);
            } else {
              showSnackBar(context, appText.noNewUpdatesFound);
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
          child: Text(appText.changelog, style: TextStyle(color: Colors.black)),
        ),
        MenuItemButton(
          style: MenuItemButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          leadingIcon: Icon(Icons.help_outline, color: Colors.black),
          child: Text(
            appText.helpFeedback,
            style: TextStyle(color: Colors.black),
          ),
          onPressed: () async {
            final result = await openUrl(steamDiscussionUrl);
            if (!result && context.mounted) {
              showSnackBar(context, appText.failedToOpen(steamDiscussionUrl));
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
          label: Text(appText.help),
          icon: Icon(Icons.help_outline),
        );
      },
    );
  }
}
