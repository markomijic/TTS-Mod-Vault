import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart'
    show ModUrlCheckResult;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BulkUrlCheckResultsDialog extends HookConsumerWidget {
  final List<ModUrlCheckResult> results;
  final bool wasCancelled;

  const BulkUrlCheckResultsDialog({
    super.key,
    required this.results,
    this.wasCancelled = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final modsWithInvalid = results
        .where((r) => r.invalidUrls.isNotEmpty)
        .toList();
    final modsWithIssues = results
        .where(
          (r) =>
              r.invalidUrls.isNotEmpty ||
              r.unreachableDomains.isNotEmpty ||
              r.uncheckedUrls.isNotEmpty,
        )
        .toList();
    final totalInvalid = modsWithInvalid.fold<int>(
      0,
      (acc, r) => acc + r.invalidUrls.length,
    );
    // Several mods can use the same domain.
    final totalUnreachable = results
        .expand((r) => r.unreachableDomains)
        .toSet()
        .length;
    final totalUnchecked = results.fold<int>(
      0,
      (acc, r) => acc + r.uncheckedUrls.length,
    );
    final hasUnchecked = totalUnchecked > 0;
    final checkedCount = results.where((r) => !r.cancelled).length;
    final hasUnreachableDomains = totalUnreachable > 0;

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        title: Row(
          children: [
            Icon(
              wasCancelled
                  ? Icons.warning_amber_rounded
                  : hasUnreachableDomains
                  ? Icons.cloud_off
                  : hasUnchecked
                  ? Icons.sync_problem
                  : Icons.check_circle,
              color: wasCancelled || hasUnreachableDomains || hasUnchecked
                  ? Colors.orange
                  : Colors.green,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                wasCancelled
                    ? appText.urlCheckCancelled
                    : hasUnreachableDomains
                    ? appText.urlCheckIncomplete
                    : hasUnchecked
                    ? appText.urlCheckUnanswered
                    : appText.urlCheckComplete,
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: 1000,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSummary(
                modsWithInvalid.length,
                totalInvalid,
                totalUnreachable,
                totalUnchecked,
                checkedCount,
              ),
              const SizedBox(height: 16),
              if (modsWithIssues.isEmpty)
                Text(
                  wasCancelled
                      ? appText.noIssuesInCompletedChecks
                      : appText.allUrlsAreValid,
                  style: const TextStyle(fontSize: 16),
                )
              else
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...modsWithIssues.map((r) => _ModSection(result: r)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(appText.close),
          ),
          if (modsWithInvalid.isNotEmpty)
            ElevatedButton.icon(
              style: primaryButtonStyle,
              onPressed: () {
                final text = modsWithInvalid
                    .map((r) => '${r.modName}\n${r.invalidUrls.join('\n')}')
                    .join('\n\n');
                copyToClipboard(context, text, showSnackBarAfterCopying: false);
              },
              icon: const Icon(Icons.copy_all),
              label: Text(appText.copyAllInvalidUrls),
            ),
        ],
      ),
    );
  }

  Widget _buildSummary(
    int modsWithInvalidCount,
    int totalInvalidCount,
    int totalUnreachableCount,
    int totalUncheckedCount,
    int checkedCount,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 12,
        runSpacing: 8,
        children: [
          _buildSummaryItem(
            appText.modsWithInvalidUrls,
            modsWithInvalidCount,
            totalInvalidCount > 0 ? Colors.red : Colors.green,
          ),
          _buildSummaryItem(
            appText.invalidUrls,
            totalInvalidCount,
            totalInvalidCount > 0 ? Colors.red : Colors.green,
          ),
          _buildSummaryItem(
            appText.unreachableDomains,
            totalUnreachableCount,
            totalUnreachableCount > 0 ? Colors.orange : Colors.green,
          ),
          if (totalUncheckedCount > 0)
            _buildSummaryItem(
              appText.uncheckedUrls,
              totalUncheckedCount,
              Colors.orange,
            ),
          _buildSummaryItem(appText.modsChecked, checkedCount, Colors.blue),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, int count, Color color) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(label),
      ],
    );
  }
}

class _ModSection extends HookConsumerWidget {
  final ModUrlCheckResult result;

  const _ModSection({required this.result});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isExpanded = useState(false);
    final hasInvalid = result.invalidUrls.isNotEmpty;
    final issueColor = hasInvalid ? Colors.red : Colors.orange;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => isExpanded.value = !isExpanded.value,
            child: Row(
              children: [
                Icon(
                  isExpanded.value
                      ? Icons.keyboard_arrow_down
                      : Icons.keyboard_arrow_right,
                  color: issueColor,
                  size: 22,
                ),
                const SizedBox(width: 4),
                Icon(
                  hasInvalid
                      ? Icons.error
                      : result.unreachableDomains.isNotEmpty
                      ? Icons.cloud_off
                      : Icons.sync_problem,
                  color: issueColor,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    [
                      appText.invalidAndUnreachable(
                        result.modName,
                        result.invalidUrls.length,
                        result.unreachableDomains.length,
                      ),
                      if (result.uncheckedUrls.isNotEmpty)
                        appText.uncheckedUrlCount(result.uncheckedUrls.length),
                    ].join(', '),
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: issueColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (isExpanded.value) ...[
          const SizedBox(height: 4),
          if (result.unreachableDomains.isNotEmpty) ...[
            Text(
              appText.unreachableDomains,
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            ...result.unreachableDomains.map(
              (domain) => SelectableText(domain),
            ),
            const SizedBox(height: 8),
          ],
          if (result.uncheckedUrls.isNotEmpty) ...[
            Text(
              appText.uncheckedUrls,
              style: TextStyle(
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            ...result.uncheckedUrls.map((url) => SelectableText(url)),
            const SizedBox(height: 8),
          ],
          if (result.invalidUrls.isNotEmpty)
            Text(
              appText.invalidUrls,
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ...result.invalidUrls.asMap().entries.map(
            (e) => _InvalidUrlRow(url: e.value, index: e.key),
          ),
        ],
      ],
    );
  }
}

class _InvalidUrlRow extends HookConsumerWidget {
  final String url;
  final int index;

  const _InvalidUrlRow({required this.url, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isHovered = useState(false);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: MouseRegion(
        onEnter: (_) => isHovered.value = true,
        onExit: (_) => isHovered.value = false,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${index + 1}. ', style: const TextStyle(fontSize: 15)),
            Expanded(
              child: Text(
                url,
                style: TextStyle(
                  fontSize: 15,
                  backgroundColor: isHovered.value
                      ? VaultColors.row
                      : Colors.transparent,
                ),
              ),
            ),
            IconButton(
              iconSize: 16,
              padding: EdgeInsets.zero,
              mouseCursor: SystemMouseCursors.click,
              onPressed: () => copyToClipboard(
                context,
                url,
                showSnackBarAfterCopying: false,
              ),
              icon: Icon(
                Icons.copy,
                size: 16,
                color: !isHovered.value ? Colors.transparent : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
