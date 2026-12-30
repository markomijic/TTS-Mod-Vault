import 'package:tts_mod_vault/src/app/theme.dart' show vaultTheme;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/assets/ui/images_viewer/images_viewer_page.dart'
    show ImagesViewerPage;
import 'package:tts_mod_vault/src/app/startup/splash_page.dart' show SplashPage;
import 'package:tts_mod_vault/src/app/updates/startup_update.dart'
    show StartupUpdatePrompt;
import 'package:tts_mod_vault/src/app/vault.dart' show Vault;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appText.appTitle,
      darkTheme: vaultTheme,
      themeMode: ThemeMode.dark,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashPage(),
        '/vault': (context) => const StartupUpdatePrompt(child: Vault()),
        '/images-viewer': (context) => const ImagesViewerPage(),
      },
    );
  }
}
