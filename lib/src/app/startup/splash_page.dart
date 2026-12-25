import 'dart:io' show Directory, FileSystemException;

import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/updates/startup_update.dart'
    show updateChecksProvider;
import 'package:hive_ce_flutter/hive_flutter.dart' show Hive, HiveX;
import 'package:flutter_hooks/flutter_hooks.dart' show useEffect, useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncData, HookConsumerWidget, WidgetRef;
import 'package:hooks_riverpod/misc.dart' show ProviderException;
import 'package:tts_mod_vault/src/shared/widgets/error_message.dart'
    show ErrorMessage;
import 'package:tts_mod_vault/src/shared/widgets/message_progress_indicator.dart'
    show MessageProgressIndicator;
import 'package:tts_mod_vault/src/app/startup/data_folder_error.dart'
    show DataFolderError;
import 'package:tts_mod_vault/src/app/startup/select_directories_widget.dart'
    show SelectDirectoriesWidget;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupCacheProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show loadingMessageProvider, modsProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/storage/data_folder.dart'
    show CopyFailed, DataInUse;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show dataFolderProvider, storageProvider;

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
    final dataError =
        useState<({Object error, bool canStartWithout})?>(null);

    Future<void> startLibrary() async {
      final result = await ref.read(modsProvider.notifier)
          .loadModsData(persistDirectories: true);
      if (context.mounted && result is AsyncData) {
        Navigator.of(context).pushReplacementNamed('/vault');
      }
    }

    Future<void> start({bool withoutEarlierData = false}) async {
      dataError.value = null;
      try {
        final folder = ref.read(dataFolderProvider);
        if (folder != null) {
          await (withoutEarlierData ? folder.startEmpty() : folder.prepare());
          await Hive.initFlutter(folder.path);
        }
      } catch (error) {
        if (!context.mounted) return;
        dataError.value = (
          error: error is ProviderException ? error.exception : error,
          canStartWithout: error is CopyFailed,
        );
        return;
      }
      if (!context.mounted) return;
      try {
        await ref.read(storageProvider).initializeStorage();
        if (!context.mounted) return;
        await ref.read(backupCacheProvider).initialize();
      } catch (error) {
        if (!context.mounted) return;
        final inUse = error is FileSystemException &&
            (error.path ?? '').endsWith('.lock');
        dataError.value = (
          error: inUse ? const DataInUse() : error,
          canStartWithout: false,
        );
        return;
      }
      if (!context.mounted) return;
      await ref.read(settingsProvider.notifier).initializeSettings();
      if (!context.mounted) return;
      directoriesNotifier.initializeDirectories();

      if (ref.read(settingsProvider).checkForUpdatesOnStart) {
        ref.read(updateChecksProvider.notifier).start();
      }

      final modsDir = ref.read(directoriesProvider).modsDir;
      final savesDir = ref.read(directoriesProvider).savesDir;

      final modsDirExists = await Directory(modsDir).exists();
      final savesDirExists = await Directory(savesDir).exists();
      if (!context.mounted) return;

      if (modsDirExists && savesDirExists) {
        await startLibrary();
      } else {
        initialModsDirExists.value = modsDirExists;
        initialSavesDirExists.value = savesDirExists;
        showSelectDirectories.value = true;
      }
    }

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) start();
      });
      return null;
    }, []);

    return SafeArea(
      child: Scaffold(
        body: Center(
          child: dataError.value != null
              ? DataFolderError(
                  error: dataError.value!.error,
                  onRetry: start,
                  onStartWithout: dataError.value!.canStartWithout
                      ? () => start(withoutEarlierData: true)
                      : null,
                )
              : modsError != null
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
