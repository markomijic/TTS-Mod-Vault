import 'package:flutter_hooks/flutter_hooks.dart' show useEffect;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:hooks_riverpod/legacy.dart'
    show StateNotifier, StateNotifierProvider;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/updates/release_check.dart'
    show checkForUpdatesOnGitHub;
import 'package:tts_mod_vault/src/app/updates/update_dialog.dart'
    show showDownloadLatestVersionDialog;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/shared/dio_provider.dart' show dioProvider;

final updateChecksProvider = StateNotifierProvider<UpdateChecks, String?>((
  ref,
) {
  return UpdateChecks(
    () => checkForUpdatesOnGitHub(dio: ref.read(dioProvider)),
  );
});

/// Hand off the startup request across route replacement. A manual check
/// takes ownership of the result so only one caller presents the update.
class UpdateChecks extends StateNotifier<String?> {
  UpdateChecks(this._lookup) : super(null);
  final Future<String> Function() _lookup;

  Future<String>? _startup;
  bool _checkingManually = false;

  Future<void> start() async {
    if (_startup != null || state != null || _checkingManually) return;
    final request = _startup = _lookup();
    final String tag;
    try {
      tag = await request;
    } catch (error) {
      // Nobody asked for it, so nobody has to know.
      debugPrint('Update check failed: $error');
      if (_startup == request) _startup = null;
      return;
    }
    if (!mounted || _startup != request) return;
    _startup = null;
    if (tag.isNotEmpty) state = tag;
  }

  /// Null means another manual caller already owns the prompt. Throws if the check
  /// fails.
  Future<String?> manual() async {
    if (_checkingManually) return null;
    _checkingManually = true;
    try {
      final pending = _startup;
      _startup = null;
      final ready = state;
      state = null;
      return ready ?? await (pending ?? _lookup());
    } finally {
      _checkingManually = false;
    }
  }

  void clear() => state = null;
}

class StartupUpdatePrompt extends HookConsumerWidget {
  const StartupUpdatePrompt({required this.child, super.key});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tag = ref.watch(updateChecksProvider);
    final route = ModalRoute.of(context);
    final current = route?.isCurrent == true;
    useEffect(() {
      if (tag == null || !current) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted ||
            !route!.isCurrent ||
            ref.read(updateChecksProvider) != tag) {
          return;
        }
        ref.read(updateChecksProvider.notifier).clear();
        if (ref.read(settingsProvider).checkForUpdatesOnStart) {
          showDownloadLatestVersionDialog(context, tag);
        }
      });
      return null;
    }, [tag, current]);
    return child;
  }
}
