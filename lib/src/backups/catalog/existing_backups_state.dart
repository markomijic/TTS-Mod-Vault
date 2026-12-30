import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod, getEarlierBackupFilenames;
import 'package:tts_mod_vault/src/shared/platform/unicode.dart' show composed;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;

class ExistingBackupsState {
  final List<ExistingBackup> backups;
  final bool deletingBackup;

  ExistingBackupsState({
    required List<ExistingBackup> backups,
    this.deletingBackup = false,
  }) : backups = List.unmodifiable(backups);

  factory ExistingBackupsState.empty() => ExistingBackupsState(
        backups: [],
      );

  // Filename selects a candidate. Only the path identifies an archive.
  late final _newestByName = _index();

  Map<String, ExistingBackup> _index() {
    final newest = <String, ExistingBackup>{};
    for (final backup in backups) {
      final name = composed(backup.filename);
      final previous = newest[name];
      if (previous == null ||
          backup.lastModifiedTimestamp > previous.lastModifiedTimestamp ||
          (backup.lastModifiedTimestamp == previous.lastModifiedTimestamp &&
              backup.filepath.compareTo(previous.filepath) < 0)) {
        newest[name] = backup;
      }
    }
    return newest;
  }

  ExistingBackup? matchFor(Mod mod, {required bool forceJsonName}) {
    if (backups.isEmpty) return null;
    final forms = [
      if (forceJsonName && mod.modType == ModTypeEnum.mod) true,
      false,
    ];
    for (final withJsonName in forms) {
      final backup =
          _newestByName[composed(getBackupFilenameByMod(mod, withJsonName))];
      if (backup != null) return backup;
    }
    for (final withJsonName in forms) {
      for (final filename in getEarlierBackupFilenames(mod, withJsonName)) {
        final backup = _newestByName[composed(filename)];
        if (backup != null) return backup;
      }
    }
    return null;
  }

  /// Never choose a restore destination from an ambiguous filename match.
  List<ExistingBackup> withMatches(Iterable<Mod> mods,
      {required bool forceJsonName}) {
    final matches = <String, String?>{};
    for (final mod in mods) {
      final backup = matchFor(mod, forceJsonName: forceJsonName);
      if (backup == null) continue;
      matches[backup.filepath] =
          matches.containsKey(backup.filepath) ? null : mod.jsonFilePath;
    }
    return [
      for (final backup in backups)
        if (matches[backup.filepath] case final String target)
          backup.copyWith(matchingModFilepath: target)
        else if (matches.containsKey(backup.filepath))
          backup.copyWith(fitsSeveral: true)
        else
          backup,
    ];
  }

  ExistingBackupsState copyWith({
    List<ExistingBackup>? backups,
    bool? deletingBackup,
  }) {
    return ExistingBackupsState(
      backups: backups ?? this.backups,
      deletingBackup: deletingBackup ?? this.deletingBackup,
    );
  }
}
