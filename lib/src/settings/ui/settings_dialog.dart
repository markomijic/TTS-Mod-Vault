import 'dart:ui' show ImageFilter;

import 'package:tts_mod_vault/src/shared/platform/desktop_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart'
    show FilteringTextInputFormatter, LengthLimitingTextInputFormatter;
import 'package:flutter_hooks/flutter_hooks.dart'
    show
        HookWidget,
        useEffect,
        useFocusNode,
        useRef,
        useState,
        useTextEditingController;
import 'package:hooks_riverpod/hooks_riverpod.dart'
    show HookConsumerWidget, WidgetRef;
import 'package:tts_mod_vault/src/downloads/ui/download_dialogs.dart'
    show showDomainReachabilityResultsDialog;
import 'package:tts_mod_vault/src/shared/widgets/custom_tooltip.dart'
    show CustomTooltip;
import 'package:tts_mod_vault/src/settings/ui/section_header.dart'
    show SectionHeader;
import 'package:tts_mod_vault/src/settings/ui/editable_list.dart'
    show EditableStringList;
import 'package:tts_mod_vault/src/settings/directories/directories.dart'
    show DirectoriesNotifier;
import 'package:tts_mod_vault/src/settings/directories/directories_state.dart'
    show DirectoriesState;
import 'package:tts_mod_vault/src/downloads/download_providers.dart'
    show downloadProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider, settingsProvider;
import 'package:tts_mod_vault/src/settings/url_replacement_preset.dart'
    show UrlReplacementPreset;
import 'package:tts_mod_vault/src/settings/settings_state.dart'
    show SettingsState;
import 'package:tts_mod_vault/src/backups/catalog/backup_sort_and_filter_state.dart'
    show BackupSortOptionEnum;
import 'package:tts_mod_vault/src/library/filtering/sort_and_filter_state.dart'
    show SortOptionEnum;
import 'package:tts_mod_vault/src/shared/widgets/snack_bar.dart'
    show showSnackBar;
import 'package:tts_mod_vault/src/localization/app_text.dart' show appText;

enum SettingsSection {
  features,
  interface,
  folders,
  network,
  updateUrlsPresets,
}

extension SettingsSectionX on SettingsSection {
  String get label {
    switch (this) {
      case SettingsSection.interface:
        return appText.interfaceSettings;
      case SettingsSection.network:
        return appText.networkSettings;
      case SettingsSection.features:
        return appText.featureSettings;
      case SettingsSection.updateUrlsPresets:
        return appText.updateUrlsPresets;
      case SettingsSection.folders:
        return appText.folders;
    }
  }

  IconData get icon {
    switch (this) {
      case SettingsSection.interface:
        return Icons.display_settings;
      case SettingsSection.network:
        return Icons.cloud_outlined;
      case SettingsSection.features:
        return Icons.extension_outlined;
      case SettingsSection.updateUrlsPresets:
        return Icons.edit;
      case SettingsSection.folders:
        return Icons.folder_outlined;
    }
  }
}

class SettingsDialog extends HookConsumerWidget {
  const SettingsDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final directoriesNotifier = ref.watch(directoriesProvider.notifier);
    final settings = ref.watch(settingsProvider);

    final selectedSection = useState<SettingsSection>(SettingsSection.features);

    // UI
    final useModsListViewBox = useState(settings.useModsListView);
    final useBackupsListViewBox = useState(settings.useBackupsListView);
    final showTitleOnCardsBox = useState(settings.showTitleOnCards);
    final showCompleteTick = useState(settings.showCompleteTick);
    final showPdfThumbnails = useState(settings.showPdfThumbnails);
    final defaultSortOption = useState(settings.defaultSortOption);
    final defaultBackupSortOption = useState(settings.defaultBackupSortOption);
    final assetUrlFontSize = useState(settings.assetUrlFontSize);
    final assetUrlFontSizeController = useTextEditingController(
      text: settings.assetUrlFontSize.toString(),
    );
    final assetUrlFontSizeFocusNode = useFocusNode();

    // Network
    final concurrentDownloadsValue = useState(settings.concurrentDownloads);
    final textFieldController = useTextEditingController(
      text: concurrentDownloadsValue.value.toString(),
    );
    final textFieldFocusNode = useFocusNode();
    final ignoredDomains = useState<List<String>>(
      List.from(settings.ignoredDomains),
    );

    // Features
    final checkForUpdatesOnStartBox = useState(settings.checkForUpdatesOnStart);
    final forceBackupJsonFilename = useState(settings.forceBackupJsonFilename);
    final showSavedObjects = useState(settings.showSavedObjects);
    final showBackupState = useState(settings.showBackupState);
    final ignoreAudioAssets = useState(settings.ignoreAudioAssets);
    final allowCustomSavesFolder = useState(settings.allowCustomSavesFolder);
    final urlPresets = useState<List<UrlReplacementPreset>>(
      List.from(settings.urlReplacementPresets),
    );

    // Folders
    final modsDir = useState(ref.read(directoriesProvider).modsDir);
    final savesDir = useState(ref.read(directoriesProvider).savesDir);
    final backupsDir = useState(ref.read(directoriesProvider).backupsDir);
    final ignoredSubfolders = useState<List<String>>(
      List.from(settings.ignoredSubfolders),
    );

    final saving = useState(false);

    Future<void> applySettings(SettingsState? changes) async {
      if (saving.value) return;
      saving.value = true;
      try {
        final notifier = ref.read(settingsProvider.notifier);
        if (changes == null) {
          await notifier.resetToDefaultSettings();
        } else {
          await notifier.saveSettings(
            changes,
            directories: DirectoriesState.fromDirs(
              modsDir.value, savesDir.value, backupsDir.value,
            ),
          );
        }
        if (context.mounted) Navigator.pop(context);
      } catch (e) {
        if (!context.mounted) return;
        saving.value = false;
        showSnackBar(context, e is FormatException
            ? e.message
            : appText.couldNotSaveSettings(e));
      }
    }

    Future<void> saveSettingsChanges() async {
      final concurrentDownloads = int.tryParse(textFieldController.text);
      if (concurrentDownloads == null ||
          concurrentDownloads < 1 ||
          concurrentDownloads > 99) {
        showSnackBar(context, appText.fontSizeInvalid);
        return;
      }

      final fontSize = double.tryParse(assetUrlFontSizeController.text);
      if (fontSize == null || fontSize < 1 || fontSize > 99) {
        showSnackBar(context, appText.assetUrlFontSizeInvalid);
        return;
      }

      final newState = SettingsState(
        useModsListView: useModsListViewBox.value,
        useBackupsListView: useBackupsListViewBox.value,
        showTitleOnCards: showTitleOnCardsBox.value,
        showCompleteTick: showCompleteTick.value,
        checkForUpdatesOnStart: checkForUpdatesOnStartBox.value,
        concurrentDownloads: concurrentDownloads,
        showSavedObjects: showSavedObjects.value,
        showBackupState: showBackupState.value,
        defaultSortOption: defaultSortOption.value,
        defaultBackupSortOption: defaultBackupSortOption.value,
        forceBackupJsonFilename: forceBackupJsonFilename.value,
        ignoreAudioAssets: ignoreAudioAssets.value,
        allowCustomSavesFolder: allowCustomSavesFolder.value,
        urlReplacementPresets: urlPresets.value
            .where(
              (p) =>
                  p.label.trim().isNotEmpty ||
                  p.oldUrl.trim().isNotEmpty ||
                  p.newUrl.trim().isNotEmpty,
            )
            .toList(),
        assetUrlFontSize: fontSize,
        ignoredSubfolders: ignoredSubfolders.value,
        ignoredDomains: ignoredDomains.value,
        showPdfThumbnails: showPdfThumbnails.value,
      );

      await applySettings(newState);
    }

    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: Dialog(
        constraints: BoxConstraints(maxHeight: 550, maxWidth: 900),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  appText.settings,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Row(
                  children: [
                    SizedBox(
                      width: 250,
                      child: ListView(
                        children: SettingsSection.values.map((section) {
                          final selected = section == selectedSection.value;
                          return ListTile(
                            leading: Icon(section.icon),
                            title: Text(
                              section.label,
                              style: TextStyle(fontSize: 18),
                            ),
                            hoverColor: Colors.transparent,
                            splashColor: Colors.transparent,
                            selected: selected,
                            selectedColor: Colors.black,
                            selectedTileColor: Colors.white,
                            mouseCursor: SystemMouseCursors.click,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            onTap: () => selectedSection.value = section,
                          );
                        }).toList(),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: IndexedStack(
                          index: selectedSection.value.index,
                          children: SettingsSection.values.map((e) {
                            switch (e) {
                              case SettingsSection.features:
                                return SettingsFeaturesColumn(
                                  checkForUpdatesOnStartBox:
                                      checkForUpdatesOnStartBox,
                                  showSavedObjects: showSavedObjects,
                                  showBackupState: showBackupState,
                                  forceBackupJsonFilename:
                                      forceBackupJsonFilename,
                                  ignoreAudioAssets: ignoreAudioAssets,
                                );

                              case SettingsSection.interface:
                                return SettingsInterfaceColumn(
                                  useModsListViewBox: useModsListViewBox,
                                  useBackupsListViewBox: useBackupsListViewBox,
                                  showTitleOnCardsBox: showTitleOnCardsBox,
                                  showCompleteTick: showCompleteTick,
                                  showPdfThumbnails: showPdfThumbnails,
                                  defaultSortOption: defaultSortOption,
                                  defaultBackupSortOption:
                                      defaultBackupSortOption,
                                  assetUrlFontSize: assetUrlFontSize,
                                  assetUrlFontSizeController:
                                      assetUrlFontSizeController,
                                  assetUrlFontSizeFocusNode:
                                      assetUrlFontSizeFocusNode,
                                );

                              case SettingsSection.folders:
                                return SettingsFoldersColumn(
                                  modsDir: modsDir,
                                  directoriesNotifier: directoriesNotifier,
                                  savesDir: savesDir,
                                  backupsDir: backupsDir,
                                  ignoredSubfolders: ignoredSubfolders,
                                  allowCustomSavesFolder:
                                      allowCustomSavesFolder,
                                );

                              case SettingsSection.network:
                                return SettingsNetworkColumn(
                                  textFieldController: textFieldController,
                                  textFieldFocusNode: textFieldFocusNode,
                                  numberValue: concurrentDownloadsValue,
                                  ignoredDomains: ignoredDomains,
                                );

                              case SettingsSection.updateUrlsPresets:
                                return SettingsUpdateUrlsPresetsColumn(
                                  urlPresets: urlPresets,
                                );
                            }
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                spacing: 8,
                children: [
                  ElevatedButton(
                    onPressed: saving.value ? null : () => applySettings(null),
                    child: Text(appText.resetToDefaults),
                  ),
                  Spacer(),
                  ElevatedButton(
                    onPressed: saving.value ? null : () => Navigator.pop(context),
                    child: Text(appText.cancel),
                  ),
                  ElevatedButton.icon(
                    onPressed: saving.value ? null : saveSettingsChanges,
                    icon: Icon(Icons.save),
                    label: Text(appText.save),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsFoldersColumn extends StatelessWidget {
  const SettingsFoldersColumn({
    super.key,
    required this.modsDir,
    required this.directoriesNotifier,
    required this.savesDir,
    required this.backupsDir,
    required this.ignoredSubfolders,
    required this.allowCustomSavesFolder,
  });

  final ValueNotifier<String> modsDir;
  final DirectoriesNotifier directoriesNotifier;
  final ValueNotifier<String> savesDir;
  final ValueNotifier<String> backupsDir;
  final ValueNotifier<List<String>> ignoredSubfolders;
  final ValueNotifier<bool> allowCustomSavesFolder;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 4,
            children: [
              SectionHeader(title: appText.modsFolder),
              CustomTooltip(
                message:
                    appText.subfoldersIncluded,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                  child: SelectableText(
                    modsDir.value,
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  String? ttsDir;
                  try {
                    ttsDir = await pickFolder();
                  } catch (e) {
                    debugPrint("File picker error $e");
                    if (context.mounted) {
                      showSnackBar(context, appText.failedToOpenFilePicker);
                      Navigator.pop(context);
                    }
                    return;
                  }

                  if (ttsDir == null) return;

                  final resolved = await directoriesNotifier.resolveModsDirectory(
                    ttsDir,
                  );
                  if (!context.mounted) return;
                  if (resolved == null) {
                    showSnackBar(context, appText.invalidModsFolder);
                  } else {
                    modsDir.value = resolved;
                  }
                },
                child: Text(appText.select),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            spacing: 4,
            children: [
              SectionHeader(title: appText.savesFolder),
              CustomTooltip(
                message:
                    appText.subfoldersIncluded,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                  child: SelectableText(
                    savesDir.value,
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  String? ttsDir;
                  try {
                    ttsDir = await pickFolder();
                  } catch (e) {
                    debugPrint("File picker error $e");
                    if (context.mounted) {
                      showSnackBar(context, appText.failedToOpenFilePicker);
                      Navigator.pop(context);
                    }
                    return;
                  }

                  if (ttsDir == null) return;

                  final resolved = await directoriesNotifier.resolveSavesDirectory(
                    ttsDir,
                    allowCustomPath: allowCustomSavesFolder.value,
                  );
                  if (!context.mounted) return;
                  if (resolved == null) {
                    showSnackBar(context, appText.invalidSavesFolder);
                  } else {
                    savesDir.value = resolved;
                  }
                },
                child: Text(appText.select),
              ),
            ],
          ),
          CheckboxListTile(
            title: Row(
              spacing: 4,
              children: [
                Text(appText.allowCustomSavesFolderPath),
                CustomTooltip(
                  message:
                      appText.customSavesFolderHint,
                  child: Icon(Icons.info_outline),
                ),
              ],
            ),
            value: allowCustomSavesFolder.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.zero,
            onChanged: (value) {
              allowCustomSavesFolder.value =
                  value ?? allowCustomSavesFolder.value;
            },
          ),
          SizedBox(height: 16),
          Row(
            spacing: 4,
            children: [
              SectionHeader(title: appText.backupsFolder),
              CustomTooltip(
                message:
                    appText.backupsFolderHint,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          Row(
            spacing: 8,
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(4),
                    color: Colors.white,
                  ),
                  child: SelectableText(
                    backupsDir.value,
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  String? dir;
                  try {
                    dir = await pickFolder();
                  } catch (e) {
                    debugPrint("File picker error $e");
                    if (context.mounted) {
                      showSnackBar(context, appText.failedToOpenFilePicker);
                      Navigator.pop(context);
                    }
                    return;
                  }

                  if (dir != null) {
                    backupsDir.value = dir;
                  }
                },
                child: Text(appText.select),
              ),
              ElevatedButton(
                onPressed: () {
                  backupsDir.value = '';
                },
                child: Text(appText.reset),
              ),
            ],
          ),
          SizedBox(height: 16),
          EditableStringList(
            title: appText.excludedSubfolders,
            tooltipMessage:
                appText.excludedSubfoldersHint,
            values: ignoredSubfolders.value,
            addLabel: appText.addSubfolderName,
            onChanged: (list) => ignoredSubfolders.value = list,
          ),
        ],
      ),
    );
  }
}

class SettingsFeaturesColumn extends StatelessWidget {
  const SettingsFeaturesColumn({
    super.key,
    required this.checkForUpdatesOnStartBox,
    required this.showSavedObjects,
    required this.showBackupState,
    required this.forceBackupJsonFilename,
    required this.ignoreAudioAssets,
  });

  final ValueNotifier<bool> checkForUpdatesOnStartBox;
  final ValueNotifier<bool> showSavedObjects;
  final ValueNotifier<bool> showBackupState;
  final ValueNotifier<bool> forceBackupJsonFilename;
  final ValueNotifier<bool> ignoreAudioAssets;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CheckboxListTile(
          title: Text(appText.checkForUpdatesOnStart),
          value: checkForUpdatesOnStartBox.value,
          checkColor: Colors.black,
          activeColor: Colors.white,
          contentPadding: EdgeInsets.all(0),
          onChanged: (value) {
            checkForUpdatesOnStartBox.value =
                value ?? checkForUpdatesOnStartBox.value;
          },
        ),
        CheckboxListTile(
          title: Row(
            spacing: 4,
            children: [
              Text(appText.showSavedObjects),
              CustomTooltip(
                message:
                    appText.showSavedObjectsHint,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          value: showSavedObjects.value,
          checkColor: Colors.black,
          activeColor: Colors.white,
          contentPadding: EdgeInsets.all(0),
          onChanged: (value) {
            showSavedObjects.value = value ?? showSavedObjects.value;
          },
        ),
        CheckboxListTile(
          title: Row(
            spacing: 4,
            children: [
              Text(
                appText.forceJsonName,
                overflow: TextOverflow.ellipsis,
              ),
              CustomTooltip(
                message:
                    appText.forceJsonNameHint,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          value: forceBackupJsonFilename.value,
          checkColor: Colors.black,
          activeColor: Colors.white,
          contentPadding: EdgeInsets.all(0),
          onChanged: (value) {
            forceBackupJsonFilename.value =
                value ?? forceBackupJsonFilename.value;
          },
        ),
        CheckboxListTile(
          title: Row(
            spacing: 4,
            children: [
              Text(appText.showBackupState),
              CustomTooltip(
                message:
                    appText.showBackupStateHint,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          value: showBackupState.value,
          checkColor: Colors.black,
          activeColor: Colors.white,
          contentPadding: EdgeInsets.all(0),
          onChanged: (value) {
            showBackupState.value = value ?? showBackupState.value;
          },
        ),
        CheckboxListTile(
          title: Row(
            spacing: 4,
            children: [
              Text(appText.excludeAudioAssets),
              CustomTooltip(
                message:
                    appText.excludeAudioHint,
                child: Icon(Icons.info_outline),
              ),
            ],
          ),
          value: ignoreAudioAssets.value,
          checkColor: Colors.black,
          activeColor: Colors.white,
          contentPadding: EdgeInsets.all(0),
          onChanged: (value) {
            ignoreAudioAssets.value = value ?? ignoreAudioAssets.value;
          },
        ),
      ],
    );
  }
}

class SettingsUpdateUrlsPresetsColumn extends StatelessWidget {
  const SettingsUpdateUrlsPresetsColumn({super.key, required this.urlPresets});

  final ValueNotifier<List<UrlReplacementPreset>> urlPresets;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Row(
          spacing: 8,
          children: [
            Icon(Icons.warning_amber_rounded),
            Text(
              appText.presetsSavedHint,
              style: TextStyle(fontSize: 16),
            ),
            Spacer(),
            ElevatedButton.icon(
              onPressed: () async {
                final result = await showDialog<UrlReplacementPreset>(
                  context: context,
                  builder: (context) => const _PresetEditorDialog(),
                );
                if (result != null) {
                  urlPresets.value = [...urlPresets.value, result];
                }
              },
              icon: const Icon(Icons.add),
              label: Text(appText.addPreset),
            ),
          ],
        ),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12,
              children: [
                ...urlPresets.value.asMap().entries.map((entry) {
                  final index = entry.key;
                  final preset = entry.value;

                  return Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                preset.label,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 16),
                              ),
                              Text(
                                appText.oldPrefixOf(preset.oldUrl),
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                appText.newPrefixOf(preset.newUrl),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit_outlined, size: 18),
                          onPressed: () async {
                            final result =
                                await showDialog<UrlReplacementPreset>(
                                  context: context,
                                  builder: (context) =>
                                      _PresetEditorDialog(preset: preset),
                                );
                            if (result != null) {
                              final newList = List<UrlReplacementPreset>.from(
                                urlPresets.value,
                              );
                              newList[index] = result;
                              urlPresets.value = newList;
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, size: 18),
                          onPressed: () {
                            final newList = List<UrlReplacementPreset>.from(
                              urlPresets.value,
                            );
                            newList.removeAt(index);
                            urlPresets.value = newList;
                          },
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SettingsInterfaceColumn extends StatelessWidget {
  const SettingsInterfaceColumn({
    super.key,
    required this.useModsListViewBox,
    required this.useBackupsListViewBox,
    required this.showTitleOnCardsBox,
    required this.showCompleteTick,
    required this.showPdfThumbnails,
    required this.defaultSortOption,
    required this.defaultBackupSortOption,
    required this.assetUrlFontSize,
    required this.assetUrlFontSizeController,
    required this.assetUrlFontSizeFocusNode,
  });

  final ValueNotifier<bool> useModsListViewBox;
  final ValueNotifier<bool> useBackupsListViewBox;
  final ValueNotifier<bool> showTitleOnCardsBox;
  final ValueNotifier<bool> showCompleteTick;
  final ValueNotifier<bool> showPdfThumbnails;
  final ValueNotifier<SortOptionEnum> defaultSortOption;
  final ValueNotifier<BackupSortOptionEnum> defaultBackupSortOption;
  final ValueNotifier<double> assetUrlFontSize;
  final TextEditingController assetUrlFontSizeController;
  final FocusNode assetUrlFontSizeFocusNode;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CheckboxListTile(
            title: Text(appText.modsAsList),
            value: useModsListViewBox.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.all(0),
            onChanged: (value) {
              useModsListViewBox.value = value ?? useModsListViewBox.value;
            },
          ),
          CheckboxListTile(
            title: Text(appText.backupsAsList),
            value: useBackupsListViewBox.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.all(0),
            onChanged: (value) {
              useBackupsListViewBox.value =
                  value ?? useBackupsListViewBox.value;
            },
          ),
          CheckboxListTile(
            title: Text(appText.modNamesOnCards),
            value: showTitleOnCardsBox.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.all(0),
            onChanged: (value) {
              showTitleOnCardsBox.value = value ?? showTitleOnCardsBox.value;
            },
          ),
          CheckboxListTile(
            title: Row(
              spacing: 4,
              children: [
                Text(appText.showCompleteTick),
                CustomTooltip(
                  message: appText.showCompleteTickHint,
                  child: Icon(Icons.info_outline),
                ),
              ],
            ),
            value: showCompleteTick.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.all(0),
            onChanged: (value) {
              showCompleteTick.value = value ?? showCompleteTick.value;
            },
          ),
          CheckboxListTile(
            title: Row(
              spacing: 4,
              children: [
                Text(appText.pdfThumbnails),
                CustomTooltip(
                  message:
                      appText.pdfThumbnailsHint,
                  child: Icon(Icons.info_outline),
                ),
              ],
            ),
            value: showPdfThumbnails.value,
            checkColor: Colors.black,
            activeColor: Colors.white,
            contentPadding: EdgeInsets.all(0),
            onChanged: (value) {
              showPdfThumbnails.value = value ?? showPdfThumbnails.value;
            },
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  appText.defaultModSort,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              DropdownButton<SortOptionEnum>(
                mouseCursor: SystemMouseCursors.click,
                value: defaultSortOption.value,
                dropdownColor: Colors.white,
                style: TextStyle(color: Colors.white),
                underline: Container(height: 2, color: Colors.white),
                focusColor: Colors.transparent,
                selectedItemBuilder: (BuildContext context) {
                  return SortOptionEnum.values.map<Widget>((item) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.label,
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList();
                },
                items: SortOptionEnum.values.map((sortOption) {
                  return DropdownMenuItem<SortOptionEnum>(
                    value: sortOption,
                    child: Text(
                      sortOption.label,
                      style: TextStyle(color: Colors.black),
                    ),
                  );
                }).toList(),
                onChanged: (SortOptionEnum? newValue) {
                  if (newValue != null) {
                    defaultSortOption.value = newValue;
                  }
                },
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  appText.defaultBackupSort,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              DropdownButton<BackupSortOptionEnum>(
                mouseCursor: SystemMouseCursors.click,
                value: defaultBackupSortOption.value,
                dropdownColor: Colors.white,
                style: TextStyle(color: Colors.white),
                underline: Container(height: 2, color: Colors.white),
                focusColor: Colors.transparent,
                selectedItemBuilder: (BuildContext context) {
                  return BackupSortOptionEnum.values.map<Widget>((item) {
                    return Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        item.label,
                        style: TextStyle(color: Colors.white),
                      ),
                    );
                  }).toList();
                },
                items: BackupSortOptionEnum.values.map((sortOption) {
                  return DropdownMenuItem<BackupSortOptionEnum>(
                    value: sortOption,
                    child: Text(
                      sortOption.label,
                      style: TextStyle(color: Colors.black),
                    ),
                  );
                }).toList(),
                onChanged: (BackupSortOptionEnum? newValue) {
                  if (newValue != null) {
                    defaultBackupSortOption.value = newValue;
                  }
                },
              ),
            ],
          ),
          Row(
            spacing: 4,
            children: [
              Text(appText.assetUrlFontSize, style: TextStyle(fontSize: 16)),
              CustomTooltip(
                message:
                    appText.fontSizeHelp,
                child: Icon(Icons.info_outline),
              ),
              Spacer(),
              SizedBox(
                width: 70,
                child: TextField(
                  textAlign: TextAlign.center,
                  controller: assetUrlFontSizeController,
                  cursorColor: Colors.black,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d{0,2}\.?\d?$'),
                    ),
                  ],
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  focusNode: assetUrlFontSizeFocusNode,
                  onChanged: (value) {
                    final num = double.tryParse(value);
                    if (num != null && num >= 1 && num <= 99) {
                      assetUrlFontSize.value = num;
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsNetworkColumn extends HookConsumerWidget {
  const SettingsNetworkColumn({
    super.key,
    required this.textFieldController,
    required this.textFieldFocusNode,
    required this.numberValue,
    required this.ignoredDomains,
  });

  final TextEditingController textFieldController;
  final FocusNode textFieldFocusNode;
  final ValueNotifier<int> numberValue;
  final ValueNotifier<List<String>> ignoredDomains;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isCheckingDomains = useState(false);
    // Nothing else shows the check, so it ends with this page. Later, because
    // providers can't change while widgets go away.
    final downloads = ref.read(downloadProvider.notifier);
    final isChecking = useRef(false);
    useEffect(
      () => () {
        if (isChecking.value) Future(downloads.cancelAllDownloads);
      },
      const [],
    );

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  spacing: 4,
                  children: [
                    Text(
                      appText.numberOfConcurrentDownloads,
                      style: TextStyle(fontSize: 16),
                    ),
                    CustomTooltip(
                      message:
                          appText.concurrentDownloadsHint,
                      child: Icon(Icons.info_outline),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 50,
                child: TextField(
                  textAlign: TextAlign.center,
                  controller: textFieldController,
                  cursorColor: Colors.black,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(2),
                  ],
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                  focusNode: textFieldFocusNode,
                  onChanged: (value) {
                    final num = int.tryParse(value);
                    if (value.startsWith("0")) {
                      textFieldController.text = '1';
                      textFieldController
                          .selection = TextSelection.fromPosition(
                        TextPosition(offset: textFieldController.text.length),
                      );
                      numberValue.value = 1;
                    } else if (num != null && num >= 1 && num <= 99) {
                      numberValue.value = num;
                    }
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: isCheckingDomains.value
                  ? null
                  : () async {
                      isCheckingDomains.value = true;
                      isChecking.value = true;
                      try {
                        final results = await ref
                            .read(downloadProvider.notifier)
                            .checkAllModAndSaveDomains();
                        if (context.mounted) {
                          await showDomainReachabilityResultsDialog(
                            context,
                            results,
                          );
                        }
                      } finally {
                        isChecking.value = false;
                        if (context.mounted) isCheckingDomains.value = false;
                      }
                    },
              icon: isCheckingDomains.value
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.travel_explore),
              label: Text(
                isCheckingDomains.value
                    ? appText.checkingDomains
                    : appText.checkAllDomains,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            appText.checkAllDomainsHint,
          ),
          SizedBox(height: 16),
          EditableStringList(
            title: appText.excludedDomains,
            tooltipMessage:
                appText.excludedDomainsHint,
            values: ignoredDomains.value,
            addLabel: appText.addDomainName,
            onChanged: (list) => ignoredDomains.value = list,
          ),
        ],
      ),
    );
  }
}

class _PresetEditorDialog extends HookWidget {
  final UrlReplacementPreset? preset;

  const _PresetEditorDialog({this.preset});

  @override
  Widget build(BuildContext context) {
    final labelController = useTextEditingController(text: preset?.label ?? '');
    final oldUrlController = useTextEditingController(
      text: preset?.oldUrl ?? '',
    );
    final newUrlController = useTextEditingController(
      text: preset?.newUrl ?? '',
    );

    return AlertDialog(
      title: Text(preset == null ? appText.addPresetTitle : appText.editPreset),
      content: SizedBox(
        width: 500,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              appText.presetLabel,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: labelController,
              autofocus: true,
              style: const TextStyle(fontSize: 14, color: Colors.black),
              decoration: const InputDecoration(
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              appText.oldUrlPrefix,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: oldUrlController,
              style: const TextStyle(fontSize: 14, color: Colors.black),
              decoration: const InputDecoration(
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              appText.newUrlPrefix,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: newUrlController,
              style: const TextStyle(fontSize: 14, color: Colors.black),
              decoration: const InputDecoration(
                fillColor: Colors.white,
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 8,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          child: Text(appText.cancel),
        ),
        ElevatedButton.icon(
          onPressed: () {
            final label = labelController.text.trim();
            final oldUrl = oldUrlController.text.trim();
            final newUrl = newUrlController.text.trim();

            if (label.isEmpty || oldUrl.isEmpty || newUrl.isEmpty) {
              return;
            }

            Navigator.pop(
              context,
              UrlReplacementPreset(
                label: label,
                oldUrl: oldUrl,
                newUrl: newUrl,
              ),
            );
          },
          icon: Icon(preset == null ? Icons.add : Icons.edit),
          label: Text(preset == null ? appText.add : appText.edit),
        ),
      ],
    );
  }
}
