import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// A number between buttons that change it. With several [steps], the largest
/// one first, the buttons show how much they change.
class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    this.steps = const [1],
    this.decimals = 0,
    required this.onChanged,
  });

  final double value;
  final double min;
  final double max;
  final List<double> steps;
  final int decimals;

  /// Null turns the buttons off.
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    final onChanged = this.onChanged;
    Widget button(double step, {required bool isLarger}) {
      final amount = step == step.roundToDouble() ? '${step.round()}' : '$step';
      final label = isLarger
          ? appText.increaseBy(amount)
          : appText.decreaseBy(amount);
      final isOn = isLarger ? value < max : value > min;
      return SizedBox(
        width: steps.length == 1 ? 32 : 48,
        height: 32,
        child: ElevatedButton(
          onPressed: isOn && onChanged != null
              ? () {
                  final next = isLarger ? value + step : value - step;
                  // Sums like 12.1 + 0.2 aren't exact.
                  final rounded = double.parse(next.toStringAsFixed(decimals));
                  onChanged(rounded.clamp(min, max));
                }
              : null,
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
          ),
          child: steps.length == 1
              ? Icon(
                  isLarger ? Icons.add : Icons.remove,
                  size: 20,
                  semanticLabel: label,
                )
              : Text(
                  isLarger ? '+$amount' : '\u2212$amount',
                  semanticsLabel: label,
                ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        for (final step in steps) button(step, isLarger: false),
        SizedBox(
          width: 44,
          child: Text(
            value.toStringAsFixed(decimals),
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        for (final step in steps.reversed) button(step, isLarger: true),
      ],
    );
  }
}
