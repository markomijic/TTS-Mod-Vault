import 'dart:io' show File;

import 'package:flutter_hooks/flutter_hooks.dart'
    show
        useMemoized,
        useScrollController,
        useState,
        useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show AsyncValueExtensions, ConsumerWidget, HookConsumerWidget, WidgetRef;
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
          child: _Title(appText.selectABackup),
        ),
      [final backup] =>
        _BackupDetails(key: ValueKey(backup.filepath), backup: backup),
      _ => _SeveralBackups(backups: selected),
    };
  }
}

class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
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
        _Title(appText.countSelected(describeBackups(backups))),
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
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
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
            ],
          ),
        ),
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
    final search = useTextEditingController();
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

    return ScrollbarStrip(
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
                search: search,
                onSearch: (text) => query.value = text,
                types: types,
                selected: onlyType.value,
                onSelected: (type) => onlyType.value = type,
              ),
            ),
            if (groups.isEmpty) _Message(appText.noFilesMatchTheSearch),
            for (final (:type, :files) in groups) ...[
              SliverToBoxAdapter(
                child: _GroupHeader(type: type, files: files),
              ),
              SliverList.builder(
                itemCount: files.length,
                itemBuilder: (_, index) => _FileRow(file: files[index]),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 8)),
            ],
          ],
        ],
      ),
    );
  }
}

class _Summary extends ConsumerWidget {
  const _Summary({required this.backup});

  final ExistingBackup backup;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBusy = ref.watch(actionInProgressProvider);
    final path = backup.matchingModFilepath;
    // Watched, because an import can add the entry.
    ref.watch(modsProvider);
    final library = ref.read(modsProvider.notifier).getAllMods();
    final Mod? mod = path != null
        ? library.where((mod) => mod.jsonFilePath == path).firstOrNull
        : modWithNewerBackup(backup, library);
    // Which one it belongs to isn't clear, so nothing leads there.
    final fitsSeveral = path == null &&
        library.any((mod) => mod.backup?.filepath == backup.filepath);
    final image = mod?.imageFilePath;
    final hasCover = image != null && File(image).existsSync();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Title(p.basenameWithoutExtension(backup.filename)),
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
                        color: Colors.grey[850]!,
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
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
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
              ElevatedButton.icon(
                icon: const Icon(Icons.folder_open),
                label: Text(appText.openInFileExplorer),
                onPressed: () => openInFileExplorer(backup.filepath),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.file_copy),
                label: Text(appText.copyFilename),
                onPressed: () => copyToClipboard(
                    context, p.basenameWithoutExtension(backup.filename)),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.delete),
                label: Text(appText.delete),
                onPressed: isBusy ? null : () => deleteBackup(context, backup),
              ),
            ],
          ),
        ),
      ],
    );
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
    required this.search,
    required this.onSearch,
    required this.types,
    required this.selected,
    required this.onSelected,
  });

  final TextEditingController search;
  final ValueChanged<String> onSearch;
  final List<AssetTypeEnum> types;
  final AssetTypeEnum? selected;
  final ValueChanged<AssetTypeEnum?> onSelected;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    );
    const textStyle =
        TextStyle(color: Colors.black, fontWeight: FontWeight.w500);
    return Container(
      width: double.infinity,
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.only(bottom: 8),
      child: Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          SizedBox(
            width: 220,
            height: 32,
            child: TextField(
              controller: search,
              onChanged: onSearch,
              style: textStyle,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                prefixIcon: const Icon(Icons.search, color: Colors.black),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.black, size: 17),
                  onPressed: () {
                    search.clear();
                    onSearch('');
                  },
                ),
                hintText: appText.searchFiles,
                hintStyle: textStyle,
                filled: true,
                fillColor: Colors.white,
                border: border,
                enabledBorder: border,
                focusedBorder: border,
              ),
            ),
          ),
          for (final type in types)
            FilterChip(
              mouseCursor: SystemMouseCursors.click,
              showCheckmark: false,
              label: Text(type.label),
              selected: selected == type,
              onSelected: (isOn) => onSelected(isOn ? type : null),
              selectedColor: Colors.white,
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({required this.type, required this.files});

  final AssetTypeEnum? type;
  final List<BackupFile> files;

  @override
  Widget build(BuildContext context) {
    final size = files.fold(0, (sum, file) => sum + file.size);
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${type?.label ?? appText.other} (${files.length})',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Text(formatSize(size)),
        ],
      ),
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
        padding: const EdgeInsets.only(top: 4),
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
