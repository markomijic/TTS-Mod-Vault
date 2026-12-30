import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// The folder with everything that the app keeps, in the user's documents.
/// Releases since 1.1 use the same one. Throws when the documents can't be reached now.
Future<String> usualDataFolder() async {
  final home =
      Platform.environment[Platform.isWindows ? 'USERPROFILE' : 'HOME'];
  String documents;
  try {
    documents = (await getApplicationDocumentsDirectory()).path;
  } on MissingPlatformDirectoryException {
    // Windows says this when the folder can't be reached now. Linux does
    // without xdg-user-dirs.
    if (Platform.isWindows || home == null) rethrow;
    documents = p.join(home, 'Documents');
  }
  await checkDocuments(documents, home);
  return p.join(documents, 'TTS Mod Vault');
}

/// Throws when [documents] is missing because its drive isn't there now. The app
/// would start with empty settings. In a home folder without links, it's a user
/// who has no such folder.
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
