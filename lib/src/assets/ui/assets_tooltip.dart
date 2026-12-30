import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class HelpTooltip extends StatelessWidget {
  const HelpTooltip({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomTooltip(
      richMessage: TextSpan(
        style: TextStyle(
          fontSize: 16,
          color: Colors.white,
          height: 1.6,
        ),
        children: [
          // Status indicators
          TextSpan(
            text: appText.legendTitle,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: appText.legendRed,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
          ),
          TextSpan(text: appText.legendMissing),
          TextSpan(
            text: appText.legendGreen,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
          ),
          TextSpan(text: appText.legendDownloaded),
          TextSpan(
            text: appText.legendBlue,
            style:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.lightBlue),
          ),
          TextSpan(text: appText.legendLastSelected),
          // Actions
          TextSpan(
            text: appText.legendActions,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          TextSpan(
            text: appText.selectedModHelp,
            style: TextStyle(height: 2),
          ),
        ],
      ),
      child: Icon(
        Icons.info_outline,
        size: 32,
      ),
    );
  }
}
