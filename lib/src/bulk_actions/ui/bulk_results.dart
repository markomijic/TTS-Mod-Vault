import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart';
import 'package:tts_mod_vault/src/bulk_actions/results/mod_update_result.dart';
import 'package:tts_mod_vault/src/bulk_actions/results/mod_url_check_result.dart';
import 'package:tts_mod_vault/src/downloads/validation/download_validation_result.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_update_results_dialog.dart';
import 'package:tts_mod_vault/src/bulk_actions/ui/bulk_url_check_results_dialog.dart';
import 'package:tts_mod_vault/src/downloads/ui/download_validation_dialog.dart';

// A bulk action can collapse the multi-selection and dispose its launch button.
// Capture the surviving navigator before awaiting the result.
Future<void> presentUrlChecks(
    BuildContext context, Future<BulkResult<ModUrlCheckResult>> pending) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final result = await pending;
  if (!navigator.mounted || (result.results.isEmpty && !result.wasCancelled)) {
    return;
  }
  await showDialog<void>(
      context: navigator.context,
      builder: (_) => BulkUrlCheckResultsDialog(
          results: result.results, wasCancelled: result.wasCancelled));
}

Future<void> presentUpdates(
    BuildContext context, Future<BulkResult<ModUpdateResult>> pending) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final result = await pending;
  if (!navigator.mounted) return;
  await showDialog<void>(
      context: navigator.context,
      builder: (_) => BulkUpdateResultsDialog(
          results: result.results, wasCancelled: result.wasCancelled));
}

Future<void> presentDownloads(BuildContext context,
    Future<List<DownloadValidationResult>> pending) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final results = await pending;
  if (navigator.mounted) {
    await showDownloadValidationResultsDialog(navigator.context, results);
  }
}
