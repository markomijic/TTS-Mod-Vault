import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart' show ProviderScope;
import 'package:tts_mod_vault/src/app/app.dart' show App;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show findDataFolderProvider;
import 'package:tts_mod_vault/src/storage/usual_data_folder.dart'
    show usualDataFolder;

/// Keep anything that can fail out of here. An error before runApp leaves the
/// window empty, without a message.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(
    overrides: [findDataFolderProvider.overrideWithValue(usualDataFolder)],
    child: App(),
  ));
}
