import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:tts_mod_vault/src/storage/data_folder.dart' show DataFolder;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// Written out, because the names that path_provider uses come from the build.
/// They changed between 2.0 and 2.1.
const _name = 'TTS Mod Vault';

/// The system's hidden place for the data of apps.
DataFolder usualDataFolder() => DataFolder(
      p.join(supportFolder(Platform.operatingSystem, Platform.environment),
          _name),
      earlier: () async {
        final home =
            Platform.environment[Platform.isWindows ? 'USERPROFILE' : 'HOME'];
        String documents;
        try {
          documents = (await getApplicationDocumentsDirectory()).path;
        } on MissingPlatformDirectoryException {
          // Windows says this when the folder can't be reached now. Linux does
          // without xdg-user-dirs, which earlier versions needed to start.
          if (Platform.isWindows || home == null) rethrow;
          documents = p.join(home, 'Documents');
        }
        await checkDocuments(documents, home);
        return p.join(documents, _name);
      },
    );

/// Throws when [documents] is missing because its drive isn't there now. In a
/// home folder without links, it's a user who has no such folder.
Future<void> checkDocuments(String documents, String? home) async {
  if (await Directory(documents).exists()) return;
  var folder = p.absolute(documents);
  while (home != null && p.isWithin(home, folder)) {
    if (await FileSystemEntity.isLink(folder)) break;
    folder = p.dirname(folder);
  }
  if (home != null && p.equals(home, folder)) return;
  throw FileSystemException(appText.theFolderIsNotThere, documents);
}

String supportFolder(String system, Map<String, String> environment) {
  String folder(String variable) {
    final value = environment[variable] ?? '';
    if (value.isEmpty) throw StateError(appText.variableNotSet(variable));
    return value;
  }

  switch (system) {
    case 'windows':
      return folder('APPDATA');
    case 'macos':
      return p.join(folder('HOME'), 'Library', 'Application Support');
    default:
      final data = environment['XDG_DATA_HOME'] ?? '';
      return p.isAbsolute(data)
          ? data
          : p.join(folder('HOME'), '.local', 'share');
  }
}
