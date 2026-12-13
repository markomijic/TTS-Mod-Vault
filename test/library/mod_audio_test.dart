import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:tts_mod_vault/src/library/mod.dart';
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show modsProvider;
import 'package:tts_mod_vault/src/storage/storage_providers.dart'
    show storageProvider;

void main() {
  late ProviderContainer container;
  late File file;
  Mod entry() => container.read(modsProvider).requireValue.mods.single;

  setUp(() async {
    final root = await Directory.systemTemp.createTemp('vault-audio-');
    container = ProviderContainer();
    addTearDown(() async {
      container.dispose();
      await Hive.close();
      await root.delete(recursive: true);
    });
    Hive.init(root.path);
    await container.read(storageProvider).initializeStorage();
    await container.read(modsProvider.future);
    file = await File('${root.path}/Game.json').writeAsString(
      '{"SaveName":"Game","CurrentAudioURL":"https://example.org/music.mp3","FaceURL":"https://example.org/card.png"}',
    );
  });

  test('incremental registration honors an existing audio override', () async {
    await container.read(storageProvider).setModAudioPreference(
          libraryEntryKey(ModTypeEnum.mod, file.path),
          AudioAssetVisibility.alwaysHide,
        );
    await container
        .read(modsProvider.notifier)
        .addSingleMod(file.path, ModTypeEnum.mod);
    expect(entry().audioVisibility, AudioAssetVisibility.alwaysHide);
    expect(entry().hasAudioAssets, isTrue);
    expect(entry().assetLists.audio, isEmpty);
    expect(entry().assetCount, 1);
  });

  test('changing visibility preserves validation and resets to global',
      () async {
    final mods = container.read(modsProvider.notifier);
    await mods.addSingleMod(file.path, ModTypeEnum.mod);
    final path = entry().jsonFilePath;
    const invalid = ['https://example.org/card.png'];
    await mods.updateModInvalidUrls(entry(), invalid);
    await mods.setAudioVisibility(path, AudioAssetVisibility.alwaysShow);
    expect(entry().assetCount, 2);
    expect(
        entry().assetLists.audio.single.url, 'https://example.org/music.mp3');
    expect(entry().invalidUrls, invalid);
    expect(
        container.read(storageProvider).getModAudioPreference(entry().entryKey),
        AudioAssetVisibility.alwaysShow);
    await mods.setAudioVisibility(path, AudioAssetVisibility.alwaysHide);
    expect(entry().assetCount, 1);
    await mods.setAudioVisibility(path, AudioAssetVisibility.useGlobalSetting);
    expect(entry().assetLists.audio, isEmpty);
    expect(entry().invalidUrls, invalid);
    expect(
        container.read(storageProvider).getAllModAudioPreferences(), isEmpty);
  });

  test('a failed preference write keeps the library available', () async {
    final mods = container.read(modsProvider.notifier);
    await mods.addSingleMod(file.path, ModTypeEnum.mod);
    final before = entry();
    await Hive.box<String>('AppData').close();
    await expectLater(
      mods.setAudioVisibility(
          before.jsonFilePath, AudioAssetVisibility.alwaysShow),
      throwsA(isA<HiveError>()),
    );
    expect(entry(), same(before));
  });
}
