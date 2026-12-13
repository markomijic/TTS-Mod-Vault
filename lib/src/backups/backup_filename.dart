import 'package:tts_mod_vault/src/state/mods/mod_model.dart' show Mod, ModTypeEnum;

String sanitizeFileName(String input) {
  // Replace characters that are invalid in most file systems
  final sanitized = input
      .replaceAll(':', '_') // colon
      .replaceAll('/', '_') // forward slash
      .replaceAll('\\', '_') // backslash
      .replaceAll('*', '_') // asterisk
      .replaceAll('?', '_') // question mark
      .replaceAll('"', '_') // double quote
      .replaceAll('<', '_') // less than
      .replaceAll('>', '_') // greater than
      .replaceAll('|', '_'); // pipe
  /*       .replaceAll('\n', '_') // newline
      .replaceAll('\r', '_') // carriage return
      .replaceAll('\t', '_') // tab
      .replaceAll('\0', '_'); // null character */

  /* Trim leading/trailing whitespace and dots
     (Leading dots can make files hidden on Unix systems,
     trailing dots/spaces can cause issues on Windows)
  */
  return sanitized.trim().replaceAll(RegExp(r'^\.+|\.+$'), '');
}

String getBackupFilenameByMod(Mod mod, bool forceIncludeJsonFilename) {
  return getBackupFilename(
    saveName: mod.saveName,
    jsonFileName: mod.jsonFileName,
    modType: mod.modType,
    forceIncludeJsonFilename: forceIncludeJsonFilename,
  );
}

/// Builds a backup filename from individual mod properties. Useful when the
/// backup name needs to be computed for a not-yet-applied value (e.g. a new
/// save name during a rename) without constructing a full [Mod].
String getBackupFilename({
  required String saveName,
  required String jsonFileName,
  required ModTypeEnum modType,
  required bool forceIncludeJsonFilename,
}) {
  // If json file name is not a number -> do not include it in backup filename unless modified by Setting
  final nameAsNumber = int.tryParse(jsonFileName);

  if (!forceIncludeJsonFilename &&
      nameAsNumber == null &&
      modType == ModTypeEnum.mod) {
    return sanitizeFileName("$saveName.ttsmod");
  }

  switch (modType) {
    case ModTypeEnum.savedObject:
      return sanitizeFileName("$saveName (saved object).ttsmod");

    default:
      return sanitizeFileName("$saveName ($jsonFileName).ttsmod");
  }
}
