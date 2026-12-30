import 'package:hooks_riverpod/hooks_riverpod.dart'
    show ConsumerWidget, ProviderListenableSelect, WidgetRef;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show settingsProvider;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/settings/ui/number_stepper.dart'
    show NumberStepper;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;

/// Changes the font size of asset URLs right away, unlike the other settings,
/// and shows a URL in that size because the dialog can cover the real ones.
class AssetUrlFontSize extends ConsumerWidget {
  const AssetUrlFontSize({super.key, this.isEnabled = true});

  /// False while the other settings are saved, which would undo a change.
  final bool isEnabled;

  static const _sample =
      'https://steamusercontent-a.akamaihd.net/ugc/1234567890123456789/'
      '0123456789ABCDEF0123456789ABCDEF01234567/';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = ref.watch(
      settingsProvider.select((settings) => settings.assetUrlFontSize),
    );

    Future<void> change(double value) async {
      try {
        await ref.read(settingsProvider.notifier).setAssetUrlFontSize(value);
      } catch (e) {
        if (context.mounted) {
          showSnackBar(context, appText.couldNotSaveSettings(e));
        }
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Row(
          spacing: 4,
          children: [
            Expanded(
              child: Row(
                spacing: 4,
                children: [
                  Flexible(
                    child: Text(
                      appText.assetUrlFontSize,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  CustomTooltip(
                    message: appText.fontSizeHelp,
                    child: const Icon(Icons.info_outline),
                  ),
                ],
              ),
            ),
            NumberStepper(
              value: size,
              min: SettingsState.minAssetUrlFontSize,
              max: SettingsState.maxAssetUrlFontSize,
              steps: const [1, 0.1],
              decimals: 1,
              onChanged: isEnabled ? change : null,
            ),
          ],
        ),
        ExcludeSemantics(
          child: Text(
            _sample,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: size, color: Colors.green),
          ),
        ),
      ],
    );
  }
}
