import 'package:flutter_hooks/flutter_hooks.dart'
    show
        HookWidget,
        useEffect,
        useFocusNode,
        useState,
        useTextEditingController;
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';

/// The title of the asset view. The line below it stays at the same height
/// with and without [help], unless a long name needs more lines.
class AssetViewTitle extends StatelessWidget {
  const AssetViewTitle(this.text, {super.key, this.help});

  final String text;
  final Widget? help;

  @override
  Widget build(BuildContext context) {
    final title = Text(
      text,
      // The list below needs some room in a small window.
      maxLines: 5,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(border: Border(bottom: VaultShapes.rule)),
      child: ConstrainedBox(
        // The help icon and the space above it
        constraints: const BoxConstraints(minHeight: 32 + 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              // Only a long one can be cut off.
              child: text.length > 60
                  ? CustomTooltip(message: text, child: title)
                  : title,
            ),
            if (help case final help?)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4, right: 4),
                child: help,
              ),
          ],
        ),
      ),
    );
  }
}

/// The filters below the title. The list can scroll behind them.
class AssetViewFilters extends StatelessWidget {
  const AssetViewFilters({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: VaultColors.panel,
      padding: const EdgeInsets.only(top: 8, bottom: 4),
      child: Wrap(spacing: 8, runSpacing: 4, children: children),
    );
  }
}

/// The header above the files of one type.
class AssetViewHeader extends StatelessWidget {
  const AssetViewHeader(
    this.text, {
    super.key,
    required this.isFirst,
    this.children = const [],
  });

  final String text;
  final bool isFirst;

  /// After the text
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: isFirst ? 0 : 8),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(border: Border(bottom: VaultShapes.rule)),
        child: Row(
          spacing: 2,
          children: [
            Text(
              text,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// Around one file.
const assetViewRowPadding = EdgeInsets.symmetric(vertical: 2);

/// The buttons at the bottom.
class AssetViewActions extends StatelessWidget {
  const AssetViewActions({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Wrap(spacing: 8, runSpacing: 8, children: children),
    );
  }
}

/// A button that opens into a search field. It closes when it is empty and
/// loses the focus.
class AssetViewSearch extends HookWidget {
  const AssetViewSearch({
    super.key,
    this.hint,
    this.text = '',
    required this.onChanged,
  });

  final String? hint;

  /// Already searched for when this is shown, also again.
  final String text;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final isOpen = useState(text.isNotEmpty);
    final controller = useTextEditingController(text: text);
    final focus = useFocusNode();
    useEffect(() {
      void onFocusChange() {
        if (!focus.hasFocus && controller.text.isEmpty) isOpen.value = false;
      }

      focus.addListener(onFocusChange);
      return () => focus.removeListener(onFocusChange);
    }, [focus, controller]);

    if (!isOpen.value) {
      return SizedBox.square(
        dimension: 32,
        child: ElevatedButton(
          onPressed: () {
            isOpen.value = true;
            focus.requestFocus();
          },
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(VaultColors.button),
            foregroundColor: WidgetStateProperty.all(VaultColors.onControl),
            padding: WidgetStateProperty.all(EdgeInsets.zero),
            shape: WidgetStateProperty.all(VaultShapes.button),
          ),
          child: Icon(
            Icons.search,
            size: 20,
            semanticLabel: hint ?? appText.search,
          ),
        ),
      );
    }

    const textStyle = TextStyle(
      color: VaultColors.onControl,
      fontWeight: FontWeight.w500,
    );
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(VaultShapes.radius),
      borderSide: BorderSide.none,
    );
    return SizedBox(
      width: 300,
      height: 32,
      child: TextField(
        controller: controller,
        focusNode: focus,
        onChanged: onChanged,
        cursorColor: VaultColors.onControl,
        style: textStyle,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20),
          prefixIcon: const Icon(Icons.search, color: VaultColors.onControl),
          suffixIcon: IconButton(
            icon: const Icon(
              Icons.clear,
              color: VaultColors.onControl,
              size: 17,
            ),
            onPressed: () {
              controller.clear();
              onChanged('');
              isOpen.value = false;
            },
          ),
          hintText: hint ?? appText.search,
          hintStyle: textStyle,
          filled: true,
          fillColor: VaultColors.field,
          border: border,
          enabledBorder: border,
          focusedBorder: border,
        ),
      ),
    );
  }
}

/// The button after the [AssetViewActions] with the less used ones.
class AssetViewMenu extends StatelessWidget {
  const AssetViewMenu({
    super.key,
    this.isEnabled = true,
    required this.children,
  });

  final bool isEnabled;
  final List<AssetViewMenuItem> children;

  @override
  Widget build(BuildContext context) {
    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStateProperty.all(VaultColors.menu),
      ),
      menuChildren: children,
      builder: (context, controller, _) => IconButton(
        tooltip: appText.moreActions,
        style: IconButton.styleFrom(
          backgroundColor: VaultColors.menu,
          foregroundColor: VaultColors.onControl,
          minimumSize: const Size(32, 32),
          maximumSize: const Size(32, 32),
        ),
        onPressed: () {
          if (!isEnabled) return;
          controller.isOpen ? controller.close() : controller.open();
        },
        icon: const Icon(Icons.more_vert, size: 16),
      ),
    );
  }
}

class AssetViewMenuItem extends StatelessWidget {
  const AssetViewMenuItem({
    super.key,
    required this.icon,
    required this.text,
    required this.onPressed,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final color = onPressed == null ? Colors.grey : VaultColors.onControl;
    return MenuItemButton(
      style: MenuItemButton.styleFrom(
        backgroundColor: VaultColors.menu,
        disabledBackgroundColor: VaultColors.menu,
      ),
      leadingIcon: Icon(icon, color: color),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(color: color)),
    );
  }
}
