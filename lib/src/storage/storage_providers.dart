import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/storage/storage.dart' show Storage;

final storageProvider = Provider((ref) => Storage());
