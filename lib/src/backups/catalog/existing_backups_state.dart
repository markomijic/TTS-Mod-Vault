import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;
import 'package:tts_mod_vault/src/backups/backup_filename.dart'
    show getBackupFilenameByMod;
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
      final previous = newest[backup.filename];
      if (previous == null ||
          backup.lastModifiedTimestamp > previous.lastModifiedTimestamp ||
          (backup.lastModifiedTimestamp == previous.lastModifiedTimestamp &&
              backup.filepath.compareTo(previous.filepath) < 0)) {
        newest[backup.filename] = backup;
      }
    }
    return newest;
  }

  ExistingBackup? matchFor(Mod mod, {required bool forceJsonName}) {
    if (backups.isEmpty) return null;
    if (forceJsonName && mod.modType == ModTypeEnum.mod) {
      final forced = _newestByName[getBackupFilenameByMod(mod, true)];
      if (forced != null) return forced;
    }
    return _newestByName[getBackupFilenameByMod(mod, false)];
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
