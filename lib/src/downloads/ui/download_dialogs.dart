import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/downloads/domain_reachability_result.dart'
    show DomainReachabilityResult;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

Future<void> showDomainReachabilityResultsDialog(
  BuildContext context,
  List<DomainReachabilityResult> results,
) async {
  if (!context.mounted) return;

  await showDialog<void>(
    context: context,
    builder: (_) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: _DomainReachabilityResultsDialog(results: results),
    ),
  );
}

class _DomainReachabilityResultsDialog extends StatelessWidget {
  final List<DomainReachabilityResult> results;

  const _DomainReachabilityResultsDialog({required this.results});

  @override
  Widget build(BuildContext context) {
    final reachableCount = results.where((result) => result.isReachable).length;
    final sorted = [...results]
      ..sort((a, b) {
        if (a.isReachable != b.isReachable) {
          return a.isReachable ? 1 : -1;
        }
        return a.domain.compareTo(b.domain);
      });

    return AlertDialog(
      title: Text(appText.domainReachabilityResults),
      content: SizedBox(
        width: 560,
        child: ConstrainedBox(
         constraints: const BoxConstraints(maxHeight: 420),
         child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              results.isEmpty
                  ? appText.noDomainsFound
                  : appText.reachabilitySummary(
                      reachableCount,
                      results.length - reachableCount,
                      results.length,
                    ),
            ),
            const SizedBox(height: 12),
            if (sorted.isNotEmpty)
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: sorted.length,
                  itemBuilder: (context, index) {
                    final result = sorted[index];
                    return ListTile(
                      dense: true,
                      leading: Icon(
                        result.isReachable ? Icons.check_circle : Icons.cancel,
                        color: result.isReachable
                            ? Colors.green
                            : Colors.redAccent,
                      ),
                      title: SelectableText(result.domain),
                      trailing: Text(
                        result.isReachable
                            ? appText.reachable
                            : appText.unreachable,
                      ),
                    );
                  },
                ),
              ),
          ],
        )),
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text(appText.close),
        ),
      ],
    );
  }
}

Future<bool> confirmBackupAfterCancellation(BuildContext context, String name,
    {required bool cleanup}) async {
  if (!context.mounted) return false;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
      title: Text(appText.downloadCancelled),
      content: Text(
        appText.backupAfterCancelQuestion(
          name,
          cleanup ? appText.cleanupStillRuns : "",
        ),
      ),
      actions: [
        ElevatedButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(appText.stop)),
        ElevatedButton(
            style: primaryButtonStyle,
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(appText.backUpAvailableFiles)),
      ],
    )),
  );
  return context.mounted && confirmed == true;
}
