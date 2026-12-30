import 'dart:io' show File;

import 'package:flutter_hooks/flutter_hooks.dart'
    show
        useMemoized,
        useScrollController,
        useState;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncValueExtensions, ConsumerWidget, HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/shared/widgets/asset_view_parts.dart';
import 'package:tts_mod_vault/src/shared/widgets/vault_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart' show AssetTypeEnum;
import 'package:tts_mod_vault/src/backups/archive/backup_contents.dart'
    show BackupFile;
import 'package:tts_mod_vault/src/backups/backup_providers.dart'
    show backupContentsProvider, selectedBackupsProvider;
import 'package:tts_mod_vault/src/backups/catalog/existing_backup.dart'
    show ExistingBackup;
import 'package:tts_mod_vault/src/backups/ui/backup_actions.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/library/mod.dart' show Mod;
import 'package:tts_mod_vault/src/library/reveal_mod.dart' show revealMod;
import 'package:tts_mod_vault/src/logging/failure_reason.dart'
    show failureReason;
import 'package:tts_mod_vault/src/shared/formatting.dart'
    show formatSize, formatTimestamp;
import 'package:tts_mod_vault/src/shared/platform/clipboard.dart'
    show copyToClipboard;
import 'package:tts_mod_vault/src/shared/platform/files.dart'
    show openInFileExplorer;
import 'package:tts_mod_vault/src/shared/widgets/grid_cover.dart'
    show GridCover;
import 'package:tts_mod_vault/src/shared/widgets/scrollbar_strip.dart'
    show ScrollbarStrip;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

/// The selected backup, or the list of them when there are several.
class SelectedBackupView extends ConsumerWidget {
  const SelectedBackupView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedBackupsProvider);
    return switch (selected) {
      [] => Align(
          alignment: Alignment.topLeft,
          child: AssetViewTitle(appText.selectABackup),
        ),
      [final backup] =>
        _BackupDetails(key: ValueKey(backup.filepath), backup: backup),
      _ => _SeveralBackups(backups: selected),
    };
  }
}

class _SeveralBackups extends HookConsumerWidget {
  const _SeveralBackups({required this.backups});

  final List<ExistingBackup> backups;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBusy = ref.watch(actionInProgressProvider);
    final scroll = useScrollController();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AssetViewTitle(appText.countSelected(describeBackups(backups))),
        Expanded(
          child: ScrollbarStrip(
            controller: scroll,
            child: ListView.builder(
              controller: scroll,
              itemCount: backups.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  p.basenameWithoutExtension(backups[index].filename),
                  style: const TextStyle(fontSize: 16),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ),
        AssetViewActions(children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.unarchive),
                label: Text(appText.importButton),
                onPressed: isBusy
                    ? null
                    : () => importSelectedBackups(context, backups),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.delete),
                label: Text(appText.delete),
                onPressed: isBusy
                    ? null
                    : () => deleteSelectedBackups(context, backups),
              ),
            ]),
      ],
    );
  }
}

class _BackupDetails extends HookConsumerWidget {
  const _BackupDetails({super.key, required this.backup});

  final ExistingBackup backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scroll = useScrollController();
    final query = useState('');
    final onlyType = useState<AssetTypeEnum?>(null);
    final contents = ref.watch(backupContentsProvider((
      path: backup.filepath,
      modified: backup.lastModifiedTimestamp,
      size: backup.fileSize,
    )));

    final files = contents.value ?? const <BackupFile>[];
    final groups = useMemoized(() {
      final wanted = query.value.toLowerCase();
      return [
        for (final type in [...AssetTypeEnum.values, null])
          if (onlyType.value == null || onlyType.value == type)
            (
              type: type,
              files: [
                for (final file in files)
                  if (file.type == type &&
                      file.name.toLowerCase().contains(wanted))
                    file,
              ],
            ),
      ].where((group) => group.files.isNotEmpty).toList();
    }, [files, query.value, onlyType.value]);
    final types = useMemoized(() {
      final used = {for (final file in files) file.type};
      return AssetTypeEnum.values.where(used.contains).toList();
    }, [files]);

    return Column(
      children: [
        AssetViewTitle(p.basenameWithoutExtension(backup.filename)),
        Expanded(
          child: ScrollbarStrip(
            controller: scroll,
            child: CustomScrollView(
              controller: scroll,
              slivers: [
                SliverToBoxAdapter(child: _Summary(backup: backup)),
                if (contents.hasError)
                  _Message(appText.backupUnreadable(failureReason(contents.error!)))
                else if (contents.isLoading)
                  _Message(appText.readingTheBackup)
                else if (files.isEmpty)
                  _Message(appText.backupEmpty)
                else ...[
                  PinnedHeaderSliver(
                    child: _FileFilters(
                      query: query.value,
                      onSearch: (text) => query.value = text,
                      types: types,
                      selected: onlyType.value,
                      onSelected: (type) => onlyType.value = type,
                    ),
                  ),
                  if (groups.isEmpty) _Message(appText.noFilesMatchTheSearch),
                  for (final (index, (:type, :files)) in groups.indexed) ...[
                    SliverToBoxAdapter(
                      child: _GroupHeader(
                        type: type,
                        files: files,
                        isFirst: index == 0,
                      ),
                    ),
                    SliverList.builder(
                      itemCount: files.length,
                      itemBuilder: (_, index) => _FileRow(file: files[index]),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
        _Actions(backup: backup),
      ],
    );
  }
}

/// The entry of [backup], and all entries.
(Mod?, List<Mod>) _watchMod(WidgetRef ref, ExistingBackup backup) {
  // Watched, because an import can add the entry.
  ref.watch(modsProvider);
  final library = ref.read(modsProvider.notifier).getAllMods();
  final path = backup.matchingModFilepath;
  return (
    path != null
        ? library.where((mod) => mod.jsonFilePath == path).firstOrNull
        : modWithNewerBackup(backup, library),
    library,
  );
}

class _Summary extends ConsumerWidget {
  const _Summary({required this.backup});

  final ExistingBackup backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = backup.matchingModFilepath;
    final (mod, library) = _watchMod(ref, backup);
    // Which one it belongs to isn't clear, so nothing leads there.
    final fitsSeveral = path == null &&
        library.any((mod) => mod.backup?.filepath == backup.filepath);
    final image = mod?.imageFilePath;
    final hasCover = image != null && File(image).existsSync();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              SizedBox.square(
                dimension: 128,
                child: hasCover
                    ? GridCover(image)
                    : ColoredBox(
                        color: VaultColors.row,
                        child: const Icon(Icons.folder_zip_outlined, size: 48),
                      ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Row(
                      spacing: 4,
                      children: [
                        Icon(
                          Icons.extension,
                          size: 20,
                          color: path != null || fitsSeveral
                              ? Colors.green
                              : Colors.red,
                        ),
                        Flexible(
                          child: Text(
                            path != null
                                ? appText.imported
                                : mod != null
                                ? appText.backupOfOlderVersion
                                : fitsSeveral
                                ? appText.importedFitsSeveralEntries
                                : appText.notImported,
                          ),
                        ),
                      ],
                    ),
                    Text(appText.assetFileCount(backup.totalAssetCount)),
                    Text(formatSize(backup.fileSize)),
                    Text(formatTimestamp('${backup.lastModifiedTimestamp}') ??
                        ''),
                    Tooltip(
                      message: p.dirname(backup.filepath),
                      child: Text(appText.folderName(backup.parentFolderName)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Actions extends ConsumerWidget {
  const _Actions({required this.backup});

  final ExistingBackup backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBusy = ref.watch(actionInProgressProvider);
    final (mod, _) = _watchMod(ref, backup);

    return AssetViewActions(children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.unarchive),
                label: Text(appText.importButton),
                onPressed: isBusy ? null : () => importBackup(context, backup),
              ),
              if (mod != null)
                ElevatedButton.icon(
                  icon: const Icon(Icons.extension),
                  label: Text(appText.goToEntry(mod.modType.label)),
                  onPressed: isBusy
                      ? null
                      : () => revealMod(ref, mod.jsonFilePath, mod.modType),
                ),
              AssetViewMenu(children: [
                AssetViewMenuItem(
                  icon: Icons.folder_open,
                  text: appText.openInFileExplorer,
                  onPressed: () => openInFileExplorer(backup.filepath),
                ),
                AssetViewMenuItem(
                  icon: Icons.file_copy,
                  text: appText.copyFilename,
                  onPressed: () => copyToClipboard(
                      context, p.basenameWithoutExtension(backup.filename)),
                ),
                AssetViewMenuItem(
                  icon: Icons.delete,
                  text: appText.delete,
                  onPressed: isBusy ? null : () => deleteBackup(context, backup),
                ),
              ]),
            ]);
  }
}

class _Message extends StatelessWidget {
  const _Message(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(text, style: const TextStyle(fontSize: 16)),
        ),
      );
}

/// Stays at the top while the files scroll below it.
class _FileFilters extends StatelessWidget {
  const _FileFilters({
    required this.query,
    required this.onSearch,
    required this.types,
    required this.selected,
    required this.onSelected,
  });

  final String query;
  final ValueChanged<String> onSearch;
  final List<AssetTypeEnum> types;
  final AssetTypeEnum? selected;
  final ValueChanged<AssetTypeEnum?> onSelected;

  @override
  Widget build(BuildContext context) {
    return AssetViewFilters(children: [
          AssetViewSearch(
              hint: appText.searchFiles, text: query, onChanged: onSearch),
          for (final type in types)
            FilterChip(
              mouseCursor: SystemMouseCursors.click,
              showCheckmark: false,
              label: Text(type.label),
              selected: selected == type,
              onSelected: (isOn) => onSelected(isOn ? type : null),
              selectedColor: VaultColors.accent,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(VaultShapes.radius),
              ),
            ),
        ]);
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.type,
    required this.files,
    required this.isFirst,
  });

  final AssetTypeEnum? type;
  final List<BackupFile> files;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final size = files.fold(0, (sum, file) => sum + file.size);
    return AssetViewHeader(
      '${type?.label ?? appText.other} (${files.length})',
      isFirst: isFirst,
      children: [const Spacer(), Text(formatSize(size))],
    );
  }
}

class _FileRow extends StatelessWidget {
  const _FileRow({required this.file});

  final BackupFile file;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onSecondaryTap: () => copyToClipboard(context, file.name),
      child: Padding(
        padding: assetViewRowPadding,
        child: Row(
          spacing: 8,
          children: [
            Expanded(
              child: Tooltip(
                message: file.name,
                waitDuration: const Duration(milliseconds: 500),
                child: Text(file.name, overflow: TextOverflow.ellipsis),
              ),
            ),
            Text(formatSize(file.size)),
          ],
        ),
      ),
    );
  }
}
