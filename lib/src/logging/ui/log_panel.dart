import 'dart:io' show File;
import 'dart:math' show max, min;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/library/reveal_mod.dart' show revealMod;
import 'package:tts_mod_vault/src/logging/log_entry.dart'
    show LogEntry, LogLevel;
import 'package:tts_mod_vault/src/logging/log_panel_state.dart'
    show LogPanelNotifier;
import 'package:tts_mod_vault/src/logging/log_providers.dart'
    show logFileProvider, logPanelProvider, logProvider, shownLogProvider;
import 'package:tts_mod_vault/src/logging/ui/log_entry_row.dart'
    show LogEntryRow;
import 'package:tts_mod_vault/src/logging/ui/log_style.dart';
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart' show openFile;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

const _topLineHeight = 36.0;

/// Puts the log below [child], which keeps at least half of the height, and
/// enough for its toolbar in a small window.
class WithLogPanel extends StatelessWidget {
  const WithLogPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: child),
          LogPanel(
            room: max(
                0,
                min(constraints.maxHeight / 2, constraints.maxHeight - 220) -
                    _topLineHeight),
          ),
        ],
      ),
    );
  }
}

class LogPanel extends HookConsumerWidget {
  const LogPanel({super.key, required this.room});

  /// How high the open part can be.
  final double room;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final (isOpen, savedHeight) = ref.watch(
        logPanelProvider.select((panel) => (panel.isOpen, panel.height)));
    final dragged = useState<double?>(null);
    final flash =
        useAnimationController(duration: const Duration(milliseconds: 900));
    ref.listen(logProvider.select((log) => log.unseenProblems), (before, now) {
      if (now > (before ?? 0)) flash.reverse(from: 1);
    });
    final height = min(room, dragged.value ?? savedHeight);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isOpen)
          _ResizeHandle(
            onDrag: (change) => dragged.value = (dragged.value ?? height) - change,
            onDone: () {
              final wanted = dragged.value;
              dragged.value = null;
              if (wanted == null) return;
              ref
                  .read(logPanelProvider.notifier)
                  .setHeight(min(room, wanted));
            },
          )
        else
          const Divider(height: 1, color: Colors.white24),
        AnimatedBuilder(
          animation: flash,
          builder: (context, child) => ColoredBox(
            color: Colors.red.withValues(alpha: flash.value * 0.7),
            child: child,
          ),
          child: _TopLine(isOpen: isOpen),
        ),
        if (isOpen)
          SizedBox(
            height: max(0, height),
            // Clipped where a very small window has no room for the filters.
            child: ClipRect(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (height >= LogPanelNotifier.minHeight) const _Filters(),
                  const Expanded(child: _Entries()),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _ResizeHandle extends StatelessWidget {
  const _ResizeHandle({required this.onDrag, required this.onDone});

  final ValueChanged<double> onDrag;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.resizeRow,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onVerticalDragUpdate: (details) => onDrag(details.delta.dy),
        onVerticalDragEnd: (_) => onDone(),
        onVerticalDragCancel: onDone,
        child: const SizedBox(
          height: 9,
          child: Center(child: Divider(height: 1, color: Colors.white54)),
        ),
      ),
    );
  }
}

/// Always there: the latest entry and how many problems came in unseen.
class _TopLine extends ConsumerWidget {
  const _TopLine({required this.isOpen});

  final bool isOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final log = ref.watch(logProvider);
    final latest = log.entries.lastOrNull;
    final unseen = log.unseenProblems;

    Future<void> openLogFile() async {
      final file = ref.read(logFileProvider);
      if (file == null) return;
      await file.flush();
      if (await File(file.path).exists()) {
        await openFile(file.path);
      } else if (context.mounted) {
        showSnackBar(context, appText.noLogFile(file.path));
      }
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        mouseCursor: SystemMouseCursors.click,
        onTap: ref.read(logPanelProvider.notifier).toggle,
        child: SizedBox(
          height: _topLineHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              spacing: 8,
              children: [
                Icon(
                  isOpen ? Icons.expand_more : Icons.expand_less,
                  size: 20,
                  semanticLabel: isOpen
                      ? appText.closeTheLog
                      : appText.openTheLog,
                ),
                Text(
                  appText.log,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
                if (unseen > 0)
                  Tooltip(
                    message: appText.newProblems(unseen),
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(unseen > 999 ? '999+' : '$unseen',
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                if (isOpen) ...[
                  const Spacer(),
                  _ToolButton(
                    icon: Icons.copy_all,
                    tooltip: appText.copyWhatIsShown,
                    onPressed: () {
                      final shown = ref.read(shownLogProvider);
                      if (shown.isEmpty) return;
                      copyToClipboard(
                          context, shown.map((entry) => entry.toText()).join('\n'),
                          showSnackBarAfterCopying: false);
                      showSnackBar(context,
                          appText.copiedLogEntries(shown.length));
                    },
                  ),
                  _ToolButton(
                    icon: Icons.delete_sweep_outlined,
                    tooltip: appText.clearLogHint,
                    onPressed: ref.read(logProvider.notifier).clear,
                  ),
                  _ToolButton(
                    icon: Icons.description_outlined,
                    tooltip: appText.openTheLogFile,
                    onPressed: openLogFile,
                  ),
                ] else if (latest != null) ...[
                  Icon(latest.level.icon,
                      size: 18,
                      color: latest.level.color,
                      semanticLabel: latest.level.label),
                  Expanded(
                    child: Text(latest.message,
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  Text(latest.clock,
                      style: const TextStyle(color: Colors.white54)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolButton extends StatelessWidget {
  const _ToolButton(
      {required this.icon, required this.tooltip, required this.onPressed});

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => IconButton(
        icon: Icon(icon, size: 20),
        tooltip: tooltip,
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        onPressed: onPressed,
      );
}

class _Filters extends HookConsumerWidget {
  const _Filters();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counts = ref.watch(logProvider).counts;
    final levels = ref.watch(logPanelProvider.select((panel) => panel.levels));
    final panel = ref.read(logPanelProvider.notifier);
    final text =
        useTextEditingController(text: ref.read(logPanelProvider).query);
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(14)),
      borderSide: BorderSide(color: Colors.white70),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        children: [
          SizedBox(
            width: 200,
            height: 28,
            child: TextField(
              controller: text,
              onChanged: panel.setQuery,
              cursorColor: Colors.white,
              style: const TextStyle(fontSize: 14, color: Colors.white),
              decoration: InputDecoration(
                hintText: appText.filter,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                enabledBorder: border,
                focusedBorder: border,
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, size: 14),
                  tooltip: appText.clearTheFilter,
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    text.clear();
                    panel.setQuery('');
                  },
                ),
              ),
            ),
          ),
          for (final level in LogLevel.values)
            _LevelButton(
              level: level,
              count: counts[level] ?? 0,
              isOn: levels.contains(level),
              onPressed: () => panel.toggleLevel(level),
            ),
        ],
      ),
    );
  }
}

class _LevelButton extends StatelessWidget {
  const _LevelButton({
    required this.level,
    required this.count,
    required this.isOn,
    required this.onPressed,
  });

  final LogLevel level;
  final int count;
  final bool isOn;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: isOn,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 28),
          maximumSize: const Size(double.infinity, 28),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          backgroundColor: isOn ? Colors.white : null,
          foregroundColor: isOn ? Colors.black : Colors.white,
          side: BorderSide(color: isOn ? Colors.white : Colors.white54),
        ),
        icon: Icon(level.icon,
            size: 16, color: isOn ? Colors.black : level.color),
        label: Text('${level.label} $count'),
      ),
    );
  }
}

/// The newest entry is at the bottom, and stays in view until the user scrolls
/// up to read.
class _Entries extends HookConsumerWidget {
  const _Entries();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(shownLogProvider);
    final hasAny = ref.watch(logProvider).entries.isNotEmpty;
    final actionInProgress = ref.watch(actionInProgressProvider);
    final scroll = useScrollController();
    final follows = useState(true);
    final isJumping = useRef(false);
    final opened = useState(const <int>{});

    void toLatest([int tries = 5]) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted || !scroll.hasClients) return;
        final position = scroll.position;
        if (!follows.value || position.pixels >= position.maxScrollExtent) {
          return;
        }
        // The extent is an estimate until the last rows are laid out.
        isJumping.value = true;
        scroll.jumpTo(position.maxScrollExtent);
        isJumping.value = false;
        if (tries > 1) toLatest(tries - 1);
      });
    }

    toLatest();

    if (entries.isEmpty) {
      return Center(
        child: Text(
          hasAny ? appText.nothingMatchesTheFilters : appText.nothingYet,
          style: const TextStyle(color: Colors.white54),
        ),
      );
    }

    void toggle(LogEntry entry) {
      final ids = {...opened.value};
      if (!ids.remove(entry.id)) {
        ids.add(entry.id);
        // Its details matter now, not the end of the list.
        follows.value = false;
      }
      opened.value = ids;
    }

    return Stack(
      children: [
        NotificationListener<ScrollMetricsNotification>(
          onNotification: (notification) {
            // Depth, because selectable text in the rows scrolls too.
            if (notification.depth == 0 &&
                notification.metrics.extentAfter < 8) {
              follows.value = true;
            }
            return true;
          },
          child: NotificationListener<ScrollUpdateNotification>(
            onNotification: (notification) {
              if (notification.depth == 0 && !isJumping.value) {
                follows.value = notification.metrics.extentAfter < 8;
              }
              return false;
            },
            child: Scrollbar(
              controller: scroll,
              child: ListView.builder(
                controller: scroll,
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  final mod = entry.mod;
                  return LogEntryRow(
                    key: ValueKey(entry.id),
                    entry: entry,
                    isOpen: opened.value.contains(entry.id),
                    onToggle: () => toggle(entry),
                    onCopy: () {
                      copyToClipboard(context, entry.toText(),
                          showSnackBarAfterCopying: false);
                      showSnackBar(context, appText.copiedTheDetails);
                    },
                    onGoToMod: actionInProgress || mod == null
                        ? null
                        : () {
                            if (!revealMod(ref, mod.path, mod.type)) {
                              showSnackBar(context,
                                  appText.notInLibraryAnymore(mod.name));
                            }
                          },
                  );
                },
              ),
            ),
          ),
        ),
        if (!follows.value)
          Positioned(
            right: 16,
            bottom: 8,
            child: ElevatedButton.icon(
              onPressed: () => follows.value = true,
              icon: const Icon(Icons.arrow_downward, size: 16),
              label: Text(appText.jumpToLatest),
            ),
          ),
      ],
    );
  }
}
