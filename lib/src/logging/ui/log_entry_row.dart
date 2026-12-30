import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/logging/log_entry.dart' show LogEntry;
import 'package:tts_mod_vault/src/logging/ui/log_style.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// One line of the log. Opened, it shows everything that is known.
class LogEntryRow extends StatelessWidget {
  const LogEntryRow({
    super.key,
    required this.entry,
    required this.isOpen,
    required this.onToggle,
    required this.onCopy,
    required this.onGoToMod,
  });

  final LogEntry entry;
  final bool isOpen;
  final VoidCallback onToggle;
  final VoidCallback onCopy;

  /// Null while an action runs, which uses the selection itself.
  final VoidCallback? onGoToMod;

  @override
  Widget build(BuildContext context) {
    final mod = entry.mod;
    return Material(
      color: isOpen ? Colors.white10 : Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            mouseCursor: SystemMouseCursors.click,
            onTap: onToggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(isOpen ? Icons.expand_more : Icons.chevron_right,
                      size: 18, color: Colors.white54),
                  Text(entry.clock, style: const TextStyle(color: Colors.white54)),
                  Icon(entry.level.icon,
                      size: 18,
                      color: entry.level.color,
                      semanticLabel: entry.level.label),
                  Expanded(
                    child: Text(
                      entry.message,
                      maxLines: isOpen ? null : 1,
                      overflow: isOpen ? null : TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isOpen)
            Padding(
              padding: const EdgeInsets.fromLTRB(34, 0, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  for (final MapEntry(:key, :value) in {
                    if (mod != null) appText.detailMod: mod.name,
                    ...entry.details,
                    if (mod != null) appText.detailJson: mod.path,
                  }.entries)
                    SelectableText.rich(TextSpan(children: [
                      TextSpan(
                          text: '$key: ',
                          style: const TextStyle(color: Colors.white54)),
                      TextSpan(text: value),
                    ])),
                  Wrap(
                    spacing: 8,
                    children: [
                      TextButton.icon(
                        onPressed: onCopy,
                        icon: const Icon(Icons.copy, size: 16),
                        label: Text(appText.copyDetails),
                      ),
                      if (mod != null)
                        TextButton.icon(
                          onPressed: onGoToMod,
                          icon: const Icon(Icons.arrow_forward, size: 16),
                          label: Text(appText.goToEntry(mod.type.label)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
