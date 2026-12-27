import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart'
    show DownloadValidationResult, DomainReachabilityResult;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

Future<void> showDownloadValidationResultsDialog(
  BuildContext context,
  Iterable<DownloadValidationResult> results,
) async {
  final issueResults = results.where((result) => result.hasIssues).toList();
  if (issueResults.isEmpty || !context.mounted) return;

  await showDialog<void>(
    context: context,
    builder: (_) => _DownloadValidationResultsDialog(results: issueResults),
  );
}

Future<void> showDomainReachabilityResultsDialog(
  BuildContext context,
  List<DomainReachabilityResult> results,
) async {
  if (!context.mounted) return;

  await showDialog<void>(
    context: context,
    builder: (_) => _DomainReachabilityResultsDialog(results: results),
  );
}

class _DownloadValidationResultsDialog extends StatelessWidget {
  final List<DownloadValidationResult> results;

  const _DownloadValidationResultsDialog({required this.results});

  @override
  Widget build(BuildContext context) {
    final unreachable = results
        .where((result) => result.unreachableDomains.isNotEmpty)
        .toList();
    final invalid =
        results.where((result) => result.invalidUrls.isNotEmpty).toList();
    final unchecked =
        results.where((result) => result.uncheckedUrls.isNotEmpty).toList();

    return AlertDialog(
      title: Text(appText.downloadCheckResults),
      content: SizedBox(
        width: 650,
        height: 420,
        child: ListView(
          children: [
            if (unreachable.isNotEmpty) ...[
              _ResultHeading(
                icon: Icons.cloud_off,
                color: Colors.orange,
                title: appText.domainsUnreachable,
                description:
                    appText.domainsUnreachableHelp,
              ),
              ...unreachable.map(
                (result) => _GroupedResult(
                  title: result.modName,
                  values: result.unreachableDomains,
                ),
              ),
            ],
            if (unreachable.isNotEmpty && invalid.isNotEmpty)
              const Divider(height: 32),
            if (invalid.isNotEmpty) ...[
              _ResultHeading(
                icon: Icons.link_off,
                color: Colors.redAccent,
                title: appText.invalidResources,
                description:
                    appText.invalidResourcesHelp,
              ),
              ...invalid.map(
                (result) => _GroupedResult(
                  title: result.modName,
                  values: result.invalidUrls,
                ),
              ),
            ],
            if (unchecked.isNotEmpty) ...[
              if (unreachable.isNotEmpty || invalid.isNotEmpty)
                const Divider(height: 32),
              _ResultHeading(
                icon: Icons.sync_problem,
                color: Colors.orange,
                title: appText.uncheckedUrls,
                description: appText.uncheckedUrlsHelp,
              ),
              ...unchecked.map(
                (result) => _GroupedResult(
                  title: result.modName,
                  values: result.uncheckedUrls,
                ),
              ),
            ],
          ],
        ),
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
        height: 420,
        child: Column(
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
              Expanded(
                child: ListView.builder(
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
        ),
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

class _ResultHeading extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String description;

  const _ResultHeading({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GroupedResult extends StatelessWidget {
  final String title;
  final List<String> values;

  const _GroupedResult({required this.title, required this.values});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      initiallyExpanded: true,
      title: Text('$title (${values.length})'),
      children: values
          .map(
            (value) => ListTile(
              dense: true,
              title: SelectableText(value),
            ),
          )
          .toList(),
    );
  }
}

Future<bool> confirmBackupAfterCancellation(BuildContext context, String name,
    {required bool cleanup}) async {
  if (!context.mounted) return false;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      title: Text(appText.downloadCancelled),
      content: Text(
        appText.backupAfterCancelQuestion(
          name,
          cleanup ? appText.cleanupStillRuns : "",
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(dialog, false),
            child: Text(appText.stop)),
        FilledButton(
            onPressed: () => Navigator.pop(dialog, true),
            child: Text(appText.backUpAvailableFiles)),
      ],
    ),
  );
  return context.mounted && confirmed == true;
}
