import 'dart:async' show Timer;

import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart'
    show useEffect, useFocusNode, useRef, useState, useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:hooks_riverpod/legacy.dart' show StateProvider;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show selectedModTypeProvider;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

class Search extends HookConsumerWidget {
  final StateProvider<String> searchQueryProvider;

  const Search({super.key, required this.searchQueryProvider});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedModType = ref.watch(selectedModTypeProvider);
    final controller = useTextEditingController();
    final focusNode = useFocusNode();
    final debounceTimer = useRef<Timer?>(null);
    final isExpanded = useState(false);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.clear();
        isExpanded.value = false;
      });
      return null;
    }, [selectedModType]);

    useEffect(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final query = ref.read(searchQueryProvider);
        controller.text = query;
        if (query.isNotEmpty) isExpanded.value = true;
      });
      return null;
    }, []);

    useEffect(() {
      return () {
        debounceTimer.value?.cancel();
      };
    }, []);

    useEffect(() {
      void onFocusChange() {
        if (!focusNode.hasFocus && controller.text.isEmpty) {
          isExpanded.value = false;
        }
      }

      focusNode.addListener(onFocusChange);
      return () => focusNode.removeListener(onFocusChange);
    }, []);

    // Something else can clear the search, such as going to an entry it hides.
    ref.listen(searchQueryProvider, (_, query) {
      if (query.isNotEmpty || controller.text.isEmpty) return;
      debounceTimer.value?.cancel();
      controller.clear();
      isExpanded.value = false;
    });

    // What was typed while the app was busy counts afterwards.
    ref.listen(actionInProgressProvider, (_, isBusy) {
      if (isBusy || controller.text == ref.read(searchQueryProvider)) return;
      debounceTimer.value?.cancel();
      ref.read(searchQueryProvider.notifier).state = controller.text;
    });

    void onSearchChanged(String value) {
      debounceTimer.value?.cancel();
      if (ref.read(actionInProgressProvider)) return;

      debounceTimer.value = Timer(const Duration(milliseconds: 150), () {
        ref.read(searchQueryProvider.notifier).state = value;
      });
    }

    return isExpanded.value
        ? SizedBox(
            width: 300,
            height: 32,
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: true,
              onChanged: onSearchChanged,
              cursorColor: VaultColors.onControl,
              style: const TextStyle(
                color: VaultColors.onControl,
                fontWeight: FontWeight.w500,
              ),
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                prefixIcon: const Icon(
                  Icons.search,
                  color: VaultColors.onControl,
                ),
                suffixIcon: IconButton(
                  mouseCursor: SystemMouseCursors.click,
                  icon: const Icon(
                    Icons.clear,
                    color: VaultColors.onControl,
                    size: 17,
                  ),
                  onPressed: () {
                    controller.clear();
                    debounceTimer.value?.cancel();
                    ref.read(searchQueryProvider.notifier).state = '';
                    isExpanded.value = false;
                  },
                ),
                hintText: appText.search,
                hintStyle: const TextStyle(
                  color: VaultColors.onControl,
                  fontWeight: FontWeight.w500,
                ),
                filled: true,
                fillColor: VaultColors.field,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(VaultShapes.radius),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          )
        : SizedBox(
            height: 32,
            width: 32,
            child: ElevatedButton(
              onPressed: () {
                isExpanded.value = true;
                focusNode.requestFocus();
              },
              style: ButtonStyle(
                backgroundColor: WidgetStateProperty.all(VaultColors.button),
                foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
                padding: WidgetStateProperty.all(EdgeInsets.zero),
                shape: WidgetStateProperty.all(VaultShapes.button),
              ),
              child: const Icon(Icons.search, size: 20),
            ),
          );
  }
}
