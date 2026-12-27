import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ProviderContainer, ProviderScope;
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show existingBackupsProvider, importBackupProvider;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/restore/import_backup.dart'
    show JsonConflictChoice, JsonImportConflict;
import 'package:tts_mod_vault/src/backups/ui/dialogs/import_backups_dialog.dart'
    show ImportBackupsDialog, ImportOptions, NewerFiles;
import 'package:tts_mod_vault/src/backups/ui/dialogs/json_conflict_dialog.dart'
    show showJsonConflictDialog;
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/shared/dialogs/confirmation.dart'
    show askToConfirm;
import 'package:tts_mod_vault/src/shared/formatting.dart'
    show formatSize;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Such as "3 backups (1.2 GB)".
String describeBackups(List<ExistingBackup> backups) {
  final size = backups.fold(0, (sum, backup) => sum + backup.fileSize);
  return '${appText.backupCount(backups.length)} (${formatSize(size)})';
}

/// A Workshop ID at the end. Other names can belong to several entries.
final _hasWorkshopId = RegExp(r' \(\d+\)\.ttsmod$', caseSensitive: false);

/// The mod that [backup] is an older version of, when the library has it and
/// uses a newer backup with the same name.
Mod? modWithNewerBackup(ExistingBackup backup, Iterable<Mod> library) {
  if (!_hasWorkshopId.hasMatch(backup.filename)) return null;
  return library
      .where((mod) =>
          mod.modType == ModTypeEnum.mod &&
          mod.backup?.filename == backup.filename &&
          mod.backup?.filepath != backup.filepath)
      .firstOrNull;
}

/// Without those that the library has, also when several entries fit.
List<ExistingBackup> notImported(
  List<ExistingBackup> backups,
  Iterable<Mod> library,
) {
  final used = {for (final mod in library) mod.backup?.filepath};
  final olderNames = {
    for (final mod in library)
      if (mod.modType == ModTypeEnum.mod) mod.backup?.filename,
  };
  return [
    for (final backup in backups)
      if (!used.contains(backup.filepath) &&
          !(olderNames.contains(backup.filename) &&
              _hasWorkshopId.hasMatch(backup.filename)))
        backup,
  ];
}

Future<void> importBackup(BuildContext context, ExistingBackup backup) =>
    _import(_Scope(context), [backup.filepath],
        folders: _foldersOf([backup]), newerFiles: NewerFiles.ask);

/// Backups that the user chose from anywhere.
Future<void> importBackupFiles(BuildContext context, List<String> paths) async {
  final scope = _Scope(context);
  if (paths.length < 2) {
    return _import(scope, paths, newerFiles: NewerFiles.ask);
  }
  final options = await _askHowToImport(
    scope,
    ImportBackupsDialog(title: appText.importBackupsTitle(paths.length)),
  );
  if (options == null) return;
  await _import(scope, paths, newerFiles: options.newerFiles);
}

Future<void> importSelectedBackups(
  BuildContext context,
  List<ExistingBackup> backups,
) async {
  final scope = _Scope(context);
  final options = await _askHowToImport(
    scope,
    ImportBackupsDialog(title: appText.importTitle(describeBackups(backups))),
  );
  if (options == null) return;
  await _import(scope, [for (final backup in backups) backup.filepath],
      folders: _foldersOf(backups), newerFiles: options.newerFiles);
}

/// Asks twice.
Future<void> importAllBackups(
  BuildContext context,
  List<ExistingBackup> backups,
) async {
  final scope = _Scope(context);
  final missing = notImported(
      backups, scope.container.read(modsProvider.notifier).getAllMods());
  final options = await _askHowToImport(
    scope,
    ImportBackupsDialog(
      title: appText.importAllTitle(describeBackups(backups)),
      importedCount: backups.length - missing.length,
      hasOthers: missing.isNotEmpty,
    ),
  );
  if (options == null || !scope.context.mounted) return;
  final chosen = options.skipImported ? missing : backups;
  final confirmed = await askToConfirm(
    scope.context,
    appText.importAllConfirm(describeBackups(chosen)),
    confirmLabel: appText.importButton,
  );
  if (!confirmed) return;
  await _import(scope, [for (final backup in chosen) backup.filepath],
      folders: _foldersOf(chosen), newerFiles: options.newerFiles);
}

Future<void> deleteBackup(BuildContext context, ExistingBackup backup) async {
  final scope = _Scope(context);
  final confirmed = await askToConfirm(
    scope.context,
    appText.deleteBackupConfirm(backup.filename),
    confirmLabel: appText.delete,
  );
  if (!confirmed || scope.isBusy) return;
  await scope.container
      .read(existingBackupsProvider.notifier)
      .deleteBackup(backup);
}

Future<void> deleteSelectedBackups(
  BuildContext context,
  List<ExistingBackup> backups,
) async {
  final scope = _Scope(context);
  final confirmed = await askToConfirm(
    scope.context,
    appText.deleteSelectedConfirm(describeBackups(backups), _forGood),
    confirmLabel: appText.delete,
  );
  if (confirmed) await _delete(scope, backups);
}

/// Asks twice.
Future<void> deleteAllBackups(
  BuildContext context,
  List<ExistingBackup> backups, {
  required bool isLimited,
}) async {
  final scope = _Scope(context);
  final what = describeBackups(backups);
  final wanted = await askToConfirm(
    scope.context,
    isLimited
        ? appText.deleteShownTitle(what)
        : appText.deleteAllTitle(what),
    confirmLabel: appText.continueLabel,
  );
  if (!wanted || !scope.context.mounted) return;
  final confirmed = await askToConfirm(
    scope.context,
    appText.deleteAllConfirm(_forGood, what),
    confirmLabel: appText.deleteForGood,
  );
  if (confirmed) await _delete(scope, backups);
}

/// Asks before it replaces a file.
Future<void> importJsonFile(BuildContext context, String jsonPath,
    String folder, ModTypeEnum type, String? imagePath) async {
  final scope = _Scope(context);
  final importer = scope.container.read(importBackupProvider.notifier);
  final existing = importer.filesToReplace(jsonPath, folder, imagePath);
  if (existing.isNotEmpty &&
      !await askToConfirm(
        scope.context,
        appText.importReplaceConfirm(existing.join('\n')),
        confirmLabel: appText.replaceButton,
      )) {
    return;
  }
  if (scope.isBusy) return;
  await importer.importJson(jsonPath, folder, type, imagePath,
      replace: existing.isNotEmpty);
}

String get _forGood => appText.deletedForGood;

/// What outlives the menu or button that started the action.
class _Scope {
  _Scope(BuildContext context)
      : container = ProviderScope.containerOf(context, listen: false),
        context = Navigator.of(context, rootNavigator: true).context;

  final ProviderContainer container;
  final BuildContext context;

  bool get isBusy => container.read(actionInProgressProvider);
}

/// Each JSON file goes back to where the entry is now.
Map<String, String> _foldersOf(List<ExistingBackup> backups) => {
      for (final backup in backups)
        if (backup.matchingModFilepath case final path?)
          backup.filepath: p.dirname(path),
    };

Future<ImportOptions?> _askHowToImport(
        _Scope scope, ImportBackupsDialog dialog) =>
    showDialog<ImportOptions>(context: scope.context, builder: (_) => dialog);

Future<void> _import(
  _Scope scope,
  List<String> paths, {
  Map<String, String> folders = const {},
  required NewerFiles newerFiles,
}) async {
  if (scope.isBusy || paths.isEmpty) return;
  await scope.container.read(bulkActionsProvider.notifier).importBackups(
        filePaths: paths,
        targetJsonDirs: folders,
        onJsonConflict: (conflict) async => switch (
            choiceFor(conflict, newerFiles)) {
          NewerFiles.keepMine => JsonConflictChoice.keepCurrent,
          NewerFiles.useBackup => JsonConflictChoice.useBackup,
          NewerFiles.ask => scope.context.mounted
              ? await showJsonConflictDialog(scope.context, conflict)
              : JsonConflictChoice.cancel,
        },
      );
}

/// The user [chose] what happens to newer files of the same game. Any other file
/// needs its own answer.
NewerFiles choiceFor(JsonImportConflict conflict, NewerFiles chose) =>
    conflict.hasOtherName ? NewerFiles.ask : chose;

Future<void> _delete(_Scope scope, List<ExistingBackup> backups) async {
  if (scope.isBusy) return;
  await scope.container.read(bulkActionsProvider.notifier).deleteBackups(backups);
}
