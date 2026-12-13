import 'package:hooks_riverpod/legacy.dart' show StateNotifierProvider;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions.dart'
    show BulkActionsNotifier;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show BulkActionsState;

final bulkActionsProvider =
    StateNotifierProvider<BulkActionsNotifier, BulkActionsState>(
      (ref) => BulkActionsNotifier(ref),
    );
