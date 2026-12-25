import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/storage/data_folder.dart' show DataFolder;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;

/// Only main.dart sets this. Without it the app uses the folder that Hive already
/// has, so tests and benchmarks can't reach the user's data.
final dataFolderProvider = Provider<DataFolder?>((ref) => null);

final storageProvider = Provider(
    (ref) => Storage(earlierFolder: ref.watch(dataFolderProvider)?.earlier));
