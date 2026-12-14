import 'package:hooks_riverpod/legacy.dart' show StateNotifierProvider;
import 'package:tts_mod_vault/src/shared/dio_provider.dart' show dioProvider;
import 'package:tts_mod_vault/src/downloads/download.dart'
    show DownloadNotifier;
import 'package:tts_mod_vault/src/downloads/download_state.dart'
    show DownloadState;

final downloadProvider = StateNotifierProvider<DownloadNotifier, DownloadState>(
  (ref) => DownloadNotifier(ref, ref.watch(dioProvider)),
);
