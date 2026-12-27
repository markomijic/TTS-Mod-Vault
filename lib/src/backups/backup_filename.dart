import 'package:tts_mod_vault/src/library/mod.dart' show Mod, ModTypeEnum;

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

/// The backup filenames that versions up to 2.2 gave [mod], if they were others.
/// Those cut a name at the first quote and didn't read escapes in it, so
/// `The "Big" Game` was `The \`. Users still have such backups.
Set<String> getEarlierBackupFilenames(Mod mod, bool forceIncludeJsonFilename) {
  final name = mod.saveName;
  if (!_escapable.hasMatch(name)) return const {};
  // Which characters were escaped depends on the tool that wrote the file. Only
  // tries what makes a difference, because this runs for the whole library.
  var written = {name};
  if (name.contains(r'\')) {
    written = {
      // Escaped line breaks stay in a name as they are, see where names are read.
      name.replaceAll(_plainBackslash, r'\\'),
      name.replaceAll(r'\', r'\\'),
    };
  }
  written = {for (final text in written) text.replaceAll('"', r'\"')};
  void also(Pattern characters, String Function(Match) escape) {
    if (!name.contains(characters)) return;
    written = {
      ...written,
      for (final text in written) text.replaceAllMapped(characters, escape),
    };
  }

  also('/', (_) => r'\/');
  also(_html, _code);
  also(_nonAscii, _code);
  return {
    for (final text in written)
      if (text.split('"').first.trim() case final cut when cut.isNotEmpty)
        getBackupFilename(
          saveName: cut,
          jsonFileName: mod.jsonFileName,
          modType: mod.modType,
          forceIncludeJsonFilename: forceIncludeJsonFilename,
        ),
  }..remove(getBackupFilenameByMod(mod, forceIncludeJsonFilename));
}

final _escapable = RegExp(r'''["\\/<>&+']|[^\x00-\x7f]''');
final _plainBackslash = RegExp(r'\\(?![nrtbf])');
final _html = RegExp("[<>&+']");
final _nonAscii = RegExp(r'[^\x00-\x7f]');

String _code(Match match) =>
    '\\u${match[0]!.codeUnitAt(0).toRadixString(16).padLeft(4, '0')}';
