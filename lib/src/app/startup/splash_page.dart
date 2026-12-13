import 'dart:io' show Directory;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncData, HookConsumerWidget, WidgetRef;
import 'package:package_info_plus/package_info_plus.dart' show PackageInfo;
import 'package:tts_mod_vault/src/shared/widgets/error_message.dart'
    show ErrorMessage;
import 'package:tts_mod_vault/src/shared/widgets/message_progress_indicator.dart'
    show MessageProgressIndicator;
import 'package:tts_mod_vault/src/app/startup/select_directories_widget.dart'
    show SelectDirectoriesWidget;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show loadingMessageProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;
import 'package:tts_mod_vault/src/app/updates/release_check.dart'
    show checkForUpdatesOnGitHub;
import 'package:tts_mod_vault/src/app/updates/update_dialog.dart'
    show showDownloadLatestVersionDialog;
import 'package:window_manager/window_manager.dart' show WindowManager;

class SplashPage extends HookConsumerWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final directoriesNotifier = ref.watch(directoriesProvider.notifier);
    final loadingMessage = ref.watch(loadingMessageProvider);
    final modsError = ref.watch(modsProvider).error;

    final initialModsDirExists = useState(false);
    final initialSavesDirExists = useState(false);
    final showSelectDirectories = useState(false);

    Future<void> startLibrary() async {
      final result = await ref.read(modsProvider.notifier)
          .loadModsData(persistDirectories: true);
      if (context.mounted && result is AsyncData) {
        Navigator.of(context).pushReplacementNamed('/vault');
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        // Small delay as a workaround for Windows Release issue
        await Future.delayed(Duration(milliseconds: 100), () async {
          final window = WindowManager.instance.getCurrent();
          if (window != null && window.isMaximizable && !window.isMaximized) {
            window.maximize();
          }
        });

        // Initialize storage, TTS Data Directory and Settings
        await ref.read(storageProvider).initializeStorage();
        await ref.read(backupCacheProvider).initialize();
        await ref.read(settingsProvider.notifier).initializeSettings();
        directoriesNotifier.initializeDirectories();

        // Check for updates on start
        if (ref.read(settingsProvider).checkForUpdatesOnStart) {
          final newTagVersion = await checkForUpdatesOnGitHub();

          if (newTagVersion.isNotEmpty) {
            final packageInfo = await PackageInfo.fromPlatform();
            final currentVersion = packageInfo.version;

            if (context.mounted) {
              await showDownloadLatestVersionDialog(
                  context, currentVersion, newTagVersion);
            }
          }
        }

        final modsDir = ref.read(directoriesProvider).modsDir;
        final savesDir = ref.read(directoriesProvider).savesDir;

        final modsDirExists = await Directory(modsDir).exists();
        final savesDirExists = await Directory(savesDir).exists();

        if (modsDirExists && savesDirExists) {
          await startLibrary();
        } else {
          initialModsDirExists.value = modsDirExists;
          initialSavesDirExists.value = savesDirExists;
          showSelectDirectories.value = true;
        }
      });
      return null;
    }, []);

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: modsError != null
              ? ErrorMessage(e: modsError, onRetry: startLibrary)
              : !showSelectDirectories.value
                  ? MessageProgressIndicator(message: loadingMessage)
                  : SelectDirectoriesWidget(
                      onLoad: startLibrary,
                      initialModsDirExists: initialModsDirExists.value,
                      initialSavesDirExists: initialSavesDirExists.value,
                    ),
        ),
      ),
    );
  }
}
