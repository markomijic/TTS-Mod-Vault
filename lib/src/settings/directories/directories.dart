import 'dart:io' show Directory, Platform;
import 'package:material_ui/material_ui.dart' show debugPrint;
import 'package:hooks_riverpod/hooks_riverpod.dart' show Ref;
import 'package:hooks_riverpod/legacy.dart' show StateNotifier;
import 'package:tts_mod_vault/src/assets/asset_type.dart'
    show AssetTypeEnum;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState, DirectoriesStateExtensions;
import 'package:path/path.dart' as path;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class DirectoriesNotifier extends StateNotifier<DirectoriesState> {
  final Ref ref;

  DirectoriesNotifier(this.ref) : super(DirectoriesState.empty());

  void initializeDirectories() {
    debugPrint("initializeDirectories");

    final modsDir = ref.read(storageProvider).getModsDir() ??
        path.joinAll([_getDefaultTtsDirectory(), 'Mods']);
    final savesDir = ref.read(storageProvider).getSavesDir() ??
        path.joinAll([_getDefaultTtsDirectory(), 'Saves']);
    final backupsDir = ref.read(storageProvider).getBackupsDir() ?? "";
    state = DirectoriesState.fromDirs(modsDir, savesDir, backupsDir);
  }

  String _getDefaultTtsDirectory() {
    debugPrint("_getDefaultTtsDirectory");

    final String userHome = _getUserHome();

    if (Platform.isWindows) {
      return path
          .joinAll([userHome, 'Documents', 'My Games', 'Tabletop Simulator']);
    }

    if (Platform.isMacOS) {
      return path.joinAll([userHome, 'Library', 'Tabletop Simulator']);
    }

    final String snapDir = path.joinAll([
      userHome,
      'snap',
      'steam',
      'common',
      '.local',
      'share',
      'Tabletop Simulator',
    ]);

    if (Directory(snapDir).existsSync()) {
      return snapDir;
    }

    return path.joinAll([userHome, '.local', 'share', 'Tabletop Simulator']);
  }

  String _getUserHome() {
    if (Platform.isWindows) {
      return Platform.environment['USERPROFILE'] ?? '';
    }
    return Platform.environment['HOME'] ?? '';
  }

  Future<void> saveDirectories() async {
    debugPrint('saveDirectories');
    await ref.read(storageProvider).saveModsDir(state.modsDir);
    await ref.read(storageProvider).saveSavesDir(state.savesDir);
    await ref.read(storageProvider).saveBackupsDir(state.backupsDir);
  }

  Future<String?> _resolve(String initialDir, String folder,
      {bool allowCustomPath = false}) async {
    if (initialDir.isEmpty) return null;
    final inside = path.join(initialDir, folder);
    final candidates = [
      if (allowCustomPath || path.basename(initialDir) == folder)
        initialDir
      else ...[
        inside,
        // Earlier versions also took names such as "TTS_Mods".
        if (initialDir.endsWith(folder)) initialDir,
      ],
    ];
    for (final candidate in candidates) {
      if (await Directory(candidate).exists()) return candidate;
    }
    return null;
  }

  Future<String?> resolveModsDirectory(String dir) => _resolve(dir, 'Mods');

  Future<String?> resolveSavesDirectory(String dir,
          {required bool allowCustomPath}) =>
      _resolve(dir, 'Saves', allowCustomPath: allowCustomPath);

  Future<bool> isModsDirectoryValid(String initialDir,
      [bool updateState = true]) async {
    final resolved = await resolveModsDirectory(initialDir);
    if (resolved == null) return false;
    if (updateState) state = state.updateMods(resolved);
    return true;
  }

  Future<bool> isSavesDirectoryValid(String initialDir,
      [bool updateState = true, bool allowCustomPath = false]) async {
    final resolved = await resolveSavesDirectory(initialDir,
        allowCustomPath: allowCustomPath);
    if (resolved == null) return false;
    if (updateState) state = state.updateSaves(resolved);
    return true;
  }

  Future<DirectoriesState?> validateChanges(DirectoriesState next,
      {required bool allowCustomSaves}) async {
    if (next.modsDir == state.modsDir &&
        next.savesDir == state.savesDir &&
        next.backupsDir == state.backupsDir) {
      return null;
    }
    final mods = await resolveModsDirectory(next.modsDir);
    if (mods == null) throw FormatException(appText.invalidModsFolder);
    final saves = await resolveSavesDirectory(next.savesDir,
        allowCustomPath: allowCustomSaves || next.savesDir == state.savesDir);
    if (saves == null) throw FormatException(appText.invalidSavesFolder);
    if (next.backupsDir.isNotEmpty &&
        next.backupsDir != state.backupsDir &&
        !await Directory(next.backupsDir).exists()) {
      throw FormatException(appText.invalidBackupsFolder);
    }
    return DirectoriesState.fromDirs(mods, saves, next.backupsDir);
  }

  void updateBackupsDirectory(String backupsDir) async {
    state = state.updateBackups(backupsDir);
  }

  /// Persists [folder] as the default backups directory and triggers a full
  /// data reload so backup state is recomputed against the new folder.
  /// Call this only AFTER backup work has completed, since the reload would
  /// otherwise disrupt an in-progress backup.
  Future<void> setAsDefaultBackupDirAndReload(String folder) async {
    if (folder.isEmpty || state.backupsDir == folder) return;
    updateBackupsDirectory(folder);
    await saveDirectories();
    if (!ref.mounted) return;
    await ref.read(modsProvider.notifier).loadModsData();
  }

  String getDirectoryByType(AssetTypeEnum type) {
    switch (type) {
      case AssetTypeEnum.assetBundle:
        return state.assetBundlesDir;
      case AssetTypeEnum.audio:
        return state.audioDir;
      case AssetTypeEnum.image:
        return state.imagesDir;
      case AssetTypeEnum.model:
        return state.modelsDir;
      case AssetTypeEnum.pdf:
        return state.pdfDir;
    }
  }

  String? getRawDirectoryByType(AssetTypeEnum type) {
    switch (type) {
      case AssetTypeEnum.image:
        return state.imagesRawDir;
      case AssetTypeEnum.model:
        return state.modelsRawDir;
      default:
        return null;
    }
  }
}
