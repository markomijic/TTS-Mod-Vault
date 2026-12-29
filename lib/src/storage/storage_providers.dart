import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;

/// Finds the folder for the app's data. Only main.dart sets this. Without it the
/// app uses the folder that Hive already has, so tests and benchmarks can't reach
/// the user's data.
final findDataFolderProvider =
    Provider<Future<String> Function()?>((ref) => null);

/// The folder for the app's data, once the start has found it.
final dataFolderProvider = StateProvider<String?>((ref) => null);

final storageProvider = Provider((ref) => Storage());
