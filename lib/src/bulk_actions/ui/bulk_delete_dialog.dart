import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart' show useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/bulk_actions/bulk_actions_state.dart'
    show PostBackupDeletionEnum;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class BulkDeleteDialog extends HookConsumerWidget {
  final String title;
  final Function(PostBackupDeletionEnum deletionOption) onConfirm;

  const BulkDeleteDialog({
    super.key,
    required this.title,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDeletion = useState(
      PostBackupDeletionEnum.deleteNonSharedAssets,
    );

    final options = PostBackupDeletionEnum.values
        .where((e) => e != PostBackupDeletionEnum.none)
        .toList();

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: AlertDialog(
        actions: [
          Row(
            spacing: 8,
            children: [
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(appText.cancel),
              ),
              ElevatedButton(
                style: primaryButtonStyle,
                onPressed: () {
                  onConfirm.call(selectedDeletion.value);
                  Navigator.pop(context);
                },
                child: Text(appText.delete),
              ),
            ],
          ),
        ],
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 16,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            Row(
              spacing: 8,
              children: [
                Expanded(child: Text(appText.sharedAssets)),
                DropdownButton<PostBackupDeletionEnum>(
                  mouseCursor: SystemMouseCursors.click,
                  value: selectedDeletion.value,
                  dropdownColor: VaultColors.menu,
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  style: TextStyle(color: Colors.white),
                  underline: Container(height: 2, color: VaultColors.line),
                  focusColor: Colors.transparent,
                  selectedItemBuilder: (BuildContext context) {
                    return options.map<Widget>((item) {
                      return Container(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.label,
                          style: TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList();
                  },
                  items: options.map((deletion) {
                    return DropdownMenuItem<PostBackupDeletionEnum>(
                      value: deletion,
                      child: Text(
                        deletion.label,
                        style: const TextStyle(color: VaultColors.onControl),
                      ),
                    );
                  }).toList(),
                  onChanged: (PostBackupDeletionEnum? newValue) {
                    if (newValue != null) {
                      selectedDeletion.value = newValue;
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
