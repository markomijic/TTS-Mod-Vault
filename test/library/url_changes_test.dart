import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/app/app_providers.dart'
    show actionInProgressProvider;
import 'package:tts_mod_vault/src/assets/asset_type.dart';
import 'package:tts_mod_vault/src/bulk_actions/bulk_action_providers.dart'
    show bulkActionsProvider;
import 'package:tts_mod_vault/src/library/library_providers.dart'
    show
        filteredModsProvider,
        libraryUrlsProvider,
        selectedModProvider,
        selectedModTypeProvider,
        sortAndFilterProvider;
import 'package:tts_mod_vault/src/settings/settings_providers.dart'
    show directoriesProvider;
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/mod.dart' show AudioAssetVisibility, ModTypeEnum;

import 'package:tts_mod_vault/src/shared/platform/json_file.dart' show stageOf;

import '../support/library_fixture.dart';

void main() {
  const old = 'https://old.example.org/a';
  const renamed = 'https://new.example.org/a';
  const from = 'https://old.example.org/';
  const to = 'https://new.example.org/';
  late LibraryFixture fixture;
  setUp(() async => fixture = await LibraryFixture.create());

  group('renaming an entry', () {
    for (final (name, newName) in [
      (r'The "Big" Game', 'Small'),
      (r'Ends with "quote"', 'Another "quoted" one'),
      (r'C:\Games\', r'D:\Games'),
      ('Plain', 'Other'),
      ('', 'Named'),
    ]) {
      test('from $name to $newName keeps the rest', () async {
        final file =
            await fixture.entry('Saves/Game.json', [old], name: name);
        final before = jsonDecode(await file.readAsString()) as Map;
        expect(
            await renameModSaveNameIsolate(RenameModParams(file.path, newName)),
            isTrue);
        expect(jsonDecode(await file.readAsString()),
            {...before, 'SaveName': newName});
      });
    }
  });

  group('"Update URLs" on old Steam links', () {
    const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/ABC/';
    const cloud = 'http://cloud-3.steamusercontent.com/ugc/1/ABC/';
    for (final prefix in [
      'https://steamusercontent-a.akamaihd.net/ugc/',
      'http://cloud-3.steamusercontent.com/ugc/',
    ]) {
      test('works with $prefix', () async {
        final json = await fixture.entry('Saves/Game.json', [cloud]);
        final image = await fixture.addImage(steam);
        final mod = (await fixture.load())['Game']!;
        expect(mod.existingAssetCount, 1);
        await fixture.library.updateUrlPrefixes(mod, [prefix], to, true);
        expect(await json.readAsString(), contains('${to}1/ABC/'));
        expect(await json.readAsString(), isNot(contains('steamuser')));
        expect(await image.exists(), isFalse);
        expect(await fixture.image('${to}1/ABC/').exists(), isTrue);
        expect((await fixture.load())['Game']!.existingAssetCount, 1);
      });
    }
  });

  test('no file is renamed when the definition has no such link', () async {
    final json = await fixture.entry('Saves/Game.json', ['${from}b']);
    final image = await fixture.addImage(old);
    final result = await updateUrlPrefixesFilesIsolate(UpdateUrlPrefixesParams(
        json.path, [from], to, true, {old: [image.path]},
        usedByOthers: const {}));
    expect(result.updated, isFalse);
    expect(await image.exists(), isTrue);
  });

  for (final single in [true, false]) {
    group(single ? '"Replace URL"' : '"Update URLs"', () {
      Future<void> change() async {
        final mod = (await fixture.load())['Game']!;
        if (single) {
          await fixture.library.updateModAsset(
              selectedMod: mod,
              oldAsset: mod.getAllAssets().single,
              assetType: AssetTypeEnum.image,
              newAssetUrl: renamed,
              renameFile: true);
        } else {
          await fixture.library.updateUrlPrefixes(mod, [from], to, true);
        }
      }

      test('renames the file of one entry', () async {
        await fixture.entry('Saves/Game.json', [old]);
        final image = await fixture.addImage(old, 'mine');
        await change();
        expect(await image.exists(), isFalse);
        expect(await fixture.image(renamed).readAsString(), 'mine');
      });

      test('keeps a file that has the new name', () async {
        await fixture.entry('Saves/Game.json', [old]);
        final image = await fixture.addImage(old, 'mine');
        // The extension doesn't matter.
        final other =
            await fixture.image(renamed, '.jpg').writeAsString('other');
        await change();
        expect(await other.readAsString(), 'other');
        expect(await image.readAsString(), 'mine');
        expect(await fixture.image(renamed).exists(), isFalse);
        expect((await fixture.load())['Game']!.existingAssetCount, 1);
      });

      for (final (title, path) in [
        ('another entry', 'Saves/Other.json'),
        ('a hidden entry', 'Saves/Saved Objects/Other.json'),
      ]) {
        test('leaves $title its file', () async {
          await fixture.entry('Saves/Game.json', [old]);
          await fixture.entry(path, [old]);
          final image = await fixture.addImage(old, 'mine');
          await change();
          expect(await image.readAsString(), 'mine');
          expect(await fixture.image(renamed).readAsString(), 'mine');
          expect(await image.parent.list().length, 2);
        });
      }

      test('leaves the file if a hidden entry cannot be read', () async {
        await fixture.entry('Saves/Game.json', [old]);
        final broken = await fixture.entry('Saves/Saved Objects/A.json', []);
        await broken.writeAsString('{');
        final image = await fixture.addImage(old, 'mine');
        await change();
        expect(await image.exists(), isTrue);
        expect(await fixture.image(renamed).exists(), isTrue);
      });
    });
  }

  test('a bulk change gives each entry the shared file', () async {
    await fixture.entry('Saves/A.json', [old]);
    await fixture.entry('Saves/B.json', [old]);
    final image = await fixture.addImage(old, 'mine');
    final mods = await fixture.load();
    await fixture.container
        .read(bulkActionsProvider.notifier)
        .updateUrlPrefixesAllMods(mods.values.toList(), [from], to, true);
    expect(await fixture.image(renamed).readAsString(), 'mine');
    final after = await fixture.load();
    expect(after.values.map((mod) => mod.existingAssetCount), [1, 1]);
    // The second entry still had it when the first one changed. Cleanup removes
    // it later.
    expect(await image.exists(), isTrue);
  });

  test('audio links change too while audio is hidden', () async {
    // It is hidden for A, and B shows it.
    for (final name in ['A', 'B']) {
      await fixture.file('Saves/$name.json').writeAsString(
          '{"SaveName":"$name","EpochTime":1700000000,"CurrentAudioURL":"$old"}');
    }
    final audio = fixture.file('Mods/Audio/httpsoldexampleorga.mp3');
    await audio.create(recursive: true);
    final mods = await fixture.load();
    await fixture.library
        .setAudioVisibility(mods['B']!.jsonFilePath, AudioAssetVisibility.alwaysShow);
    final entries = fixture.library.getAllMods()
      ..sort((a, b) => a.jsonFileName.compareTo(b.jsonFileName));
    await fixture.container
        .read(bulkActionsProvider.notifier)
        .updateUrlPrefixesAllMods(entries, [from], to, true);
    expect(await fixture.file('Saves/A.json').readAsString(), contains(renamed));
    expect(await fixture.file('Saves/B.json').readAsString(), contains(renamed));
    expect(fixture.file('Mods/Audio/httpsnewexampleorga.mp3').existsSync(),
        isTrue);

    // The same for a single entry.
    final mod = (await fixture.load())['A']!;
    expect(mod.getAllAssets(), isEmpty);
    await fixture.library.updateUrlPrefixes(mod, [to], from, false);
    expect(await fixture.file('Saves/A.json').readAsString(), contains(old));
  });

  test('a file that the entry still uses in another way stays', () async {
    // The definition changed since the load, so one link is not known.
    final json = await fixture.entry('Saves/Game.json', [old]);
    final image = await fixture.addImage(old, 'mine');
    final result = await updateUrlPrefixesFilesIsolate(UpdateUrlPrefixesParams(
        (await fixture.entry('Saves/Game.json', [old, '${from}A'])).path,
        [from], to, true, {old: [image.path]},
        usedByOthers: const {}));
    expect(result.updated, isTrue);
    expect(await json.readAsString(), contains('${from}A'));
    expect(await image.exists(), isTrue);
    expect(await fixture.image(renamed).exists(), isTrue);
  });

  group('renaming a saved object', () {
    late File json;
    setUp(() async {
      await fixture.set({'showSavedObjects': true, 'ignoreAudioAssets': true});
      json = await fixture.entry('Saves/Saved Objects/Box/Dice.json', [old]);
      await fixture.file('Saves/Saved Objects/Box/Dice.png').writeAsString('x');
      await fixture.addImage(old);
    });

    test('renames its files and keeps what belongs to it', () async {
      final mod = (await fixture.load())['Dice']!;
      await fixture.library
          .setAudioVisibility(mod.jsonFilePath, AudioAssetVisibility.alwaysShow);
      final backups = await Directory(p.join(fixture.root.path, 'Backups'))
          .create();
      final backup = File(p.join(backups.path, 'Dice (saved object).ttsmod'));
      await backup.writeAsString('zip');
      fixture.container
          .read(directoriesProvider.notifier)
          .updateBackupsDirectory(backups.path);
      final loaded = (await fixture.load())['Dice']!;
      fixture.container.read(selectedModTypeProvider.notifier).state =
          ModTypeEnum.savedObject;
      expect(loaded.backup, isNotNull);
      expect(
          await fixture.library.renameMod(loaded, 'Cube', renameBackup: true),
          isTrue);
      for (final isReloaded in [false, true]) {
        if (isReloaded) await fixture.load();
        final entry = fixture.library.getAllMods().single;
        expect(entry.saveName, 'Cube');
        expect(p.basename(entry.jsonFilePath), 'Cube.json');
        expect(p.basename(entry.imageFilePath!), 'Cube.png');
        expect(entry.existingAssetCount, 1);
        expect(entry.audioVisibility, AudioAssetVisibility.alwaysShow);
        expect(entry.backup?.filename, 'Cube (saved object).ttsmod');
        expect(
            fixture.container.read(libraryUrlsProvider)[entry.entryKey],
            isNotNull);
        expect(fixture.container.read(selectedModProvider)?.saveName, 'Cube');
      }
      expect(await json.exists(), isFalse);
    });

    test('takes over nothing from an earlier file with that name', () async {
      final cube = await fixture.entry('Saves/Saved Objects/Box/Cube.json', []);
      await fixture.load();
      await fixture.library
          .setAudioVisibility(cube.path, AudioAssetVisibility.alwaysHide);
      await cube.delete();
      final mod = (await fixture.load())['Dice']!;
      await fixture.library.updateModInvalidUrls(mod, [old]);
      await fixture.library.renameMod(
          fixture.library.getAllMods().single, 'Cube');
      final renamed = (await fixture.load())['Cube']!;
      expect(renamed.audioVisibility, AudioAssetVisibility.useGlobalSetting);
      expect(renamed.invalidUrls, [old]);
    });

    test('never replaces another one', () async {
      final other =
          await fixture.entry('Saves/Saved Objects/Box/Cube.json', []);
      final before = await other.readAsString();
      final mod = (await fixture.load())['Dice']!;
      for (final name in ['Cube', 'a/b', 'a:b', '..', '']) {
        expect(await fixture.library.renameMod(mod, name), isFalse);
      }
      expect(await other.readAsString(), before);
      expect(await json.exists(), isTrue);
    });

    test('works if only the case differs', () async {
      final mod = (await fixture.load())['Dice']!;
      expect(await fixture.library.renameMod(mod, 'DICE'), isTrue);
      expect((await fixture.load()).keys, ['DICE']);
    });
  });

  test('a change does not make an entry new', () async {
    final json = await fixture.entry('Saves/Game.json', [old]);
    final day = DateTime(2020, 5, 17);
    // This also moves the creation back.
    await json.setLastModified(day);
    await json.setLastModified(DateTime.now());
    final mod = (await fixture.load())['Game']!;
    final created = day.millisecondsSinceEpoch ~/ 1000;
    expect(mod.createdAtTimestamp, created);
    await fixture.library.renameMod(mod, 'New');
    expect((await fixture.load())['Game']!.createdAtTimestamp, created);
    expect((await json.stat()).modified.isAfter(day.add(const Duration(days: 1))),
        isTrue);
  }, testOn: 'mac-os');

  test('forced JSON names in backups take effect at once', () async {
    await fixture.entry('Mods/Workshop/one.json', [old]);
    final backups =
        await Directory(p.join(fixture.root.path, 'Backups')).create();
    for (final name in ['Game.ttsmod', 'Game (one).ttsmod']) {
      await File(p.join(backups.path, name)).writeAsString('zip');
    }
    fixture.container
        .read(directoriesProvider.notifier)
        .updateBackupsDirectory(backups.path);
    await fixture.load();
    String? matched() => fixture.library.getAllMods().single.backup?.filename;
    expect(matched(), 'Game.ttsmod');
    await fixture.set({'forceBackupJsonFilename': true});
    expect(matched(), 'Game (one).ttsmod');
    await fixture.set({'forceBackupJsonFilename': false});
    expect(matched(), 'Game.ttsmod');
  });

  test('"Replace URL" replaces both Steam addresses', () async {
    const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/ABC/';
    const cloud = 'http://cloud-3.steamusercontent.com/ugc/1/ABC/';
    final json = await fixture.entry('Saves/Game.json', [cloud, steam]);
    await fixture.addImage(steam, 'mine');
    final mod = (await fixture.load())['Game']!;
    await fixture.library.updateModAsset(
        selectedMod: mod,
        oldAsset: mod.getAllAssets().first,
        assetType: AssetTypeEnum.image,
        newAssetUrl: renamed,
        renameFile: true);
    expect(await json.readAsString(), isNot(contains('steamuser')));
    expect(await fixture.image(renamed).readAsString(), 'mine');
  });

  test('"Replace URL" changes nothing if the link is gone', () async {
    await fixture.entry('Saves/Game.json', [old]);
    final image = await fixture.addImage(old, 'mine');
    final mod = (await fixture.load())['Game']!;
    await fixture.entry('Saves/Game.json', ['${from}A']);
    await fixture.library.updateModAsset(
        selectedMod: mod,
        oldAsset: mod.getAllAssets().single,
        assetType: AssetTypeEnum.image,
        newAssetUrl: renamed,
        renameFile: true);
    expect(await image.exists(), isTrue);
    expect(fixture.log.last.message, contains('refresh first'));
    // The library stays usable.
    expect(fixture.library.getAllMods(), hasLength(1));
  });

  group('replacing URLs', () {
    String replace(String json, Map<String, String> urls, [List<String>? starts]) =>
        replaceUrls(json, starts ?? urls.keys.toList(), urls).json;

    test('changes whole URLs only, and each once', () {
      const urls = {old: '${old}bc'};
      expect(replace('"$old" "${old}b" "x$old" "https://p.org/?u=$old"', urls),
          '"${old}bc" "${old}b" "x$old" "https://p.org/?u=$old"');
      expect(replace('"$from" "$old"', {from: to, old: renamed}, [from]),
          '"$to" "$renamed"');
    });

    test('finds them in scripts, languages and escaped text', () {
      const urls = {old: renamed};
      for (final (before, after) in [
        (r'"\"URL\": \"' + old + r'\""', r'"\"URL\": \"' + renamed + r'\""'),
        ('"{en}$old{fr}$old"', '"{en}$renamed{fr}$renamed"'),
        ("\"url = '$old'\"", "\"url = '$renamed'\""),
        (r'"a\n' + old + r'\r\n"', r'"a\n' + renamed + r'\r\n"'),
        (r'"https:\/\/old.example.org\/a"', '"$renamed"'),
        ('"[[$old]] ($old) x = $old, $old"',
            '"[[$renamed]] ($renamed) x = $renamed, $renamed"'),
        ('"&quot;$old&quot;"', '"&quot;$renamed&quot;"'),
      ]) {
        expect(replace(before, urls), after);
      }
    });

    test('replaces several in one line of a script', () {
      const other = 'https://old.example.org/b';
      expect(
          replace("\"x = '$old'; y = '$other'; z = '$other' .. '$old'\"",
              {old: renamed, other: '${to}b'}),
          "\"x = '$renamed'; y = '${to}b'; z = '${to}b' .. '$renamed'\"");
      expect(replace("\"x = '$other'; y = '$old'\"", {old: renamed}, [from]),
          "\"x = '$other'; y = '$renamed'\"");
    });

    test('stays fast with many URLs in one line', () {
      final line = "x = '$old';" * 20000;
      final watch = Stopwatch()..start();
      expect(replace('"$line"', {old: renamed}),
          '"${line.replaceAll(old, renamed)}"');
      expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
    });

    test('keeps values that only begin with the URL', () {
      const urls = {old: renamed};
      for (final json in ['"$old,2.png"', '"{en}$old b"', r'"' '$old' r'\u0026b"']) {
        expect(replace(json, urls), json);
      }
      expect(replace(r'"' '$old' r'\u0026b"', {'$old&b': renamed}), '"$renamed"');
    });

    test('a new URL that contains the old Steam address is put in once', () {
      const steam = 'https://steamusercontent-a.akamaihd.net/ugc/1/';
      const cloud = 'http://cloud-3.steamusercontent.com/ugc/1/';
      const archived = 'https://archive.example.org/$cloud';
      expect(replace('"$steam" "$cloud"', {steam: archived}),
          '"$archived" "$archived"');
      expect(replace('"$cloud"', {steam: renamed}, ['https://']), '"$renamed"');
    });
  });

  test('an empty old prefix changes nothing', () async {
    final json = await fixture.entry('Saves/Game.json', [old, 'https://other.org/']);
    final mod = (await fixture.load())['Game']!;
    await fixture.library.updateUrlPrefixes(mod, ['', ' '], to, true);
    expect(await json.readAsString(), contains(old));
    await fixture.library.updateUrlPrefixes(mod, [from, ''], to, true);
    expect(await json.readAsString(), contains(renamed));
    expect(await json.readAsString(), contains('"https://other.org/"'));
  });

  test('a new link that would break the file is refused', () async {
    final json = await fixture.entry('Saves/Game.json', [old]);
    final before = await json.readAsString();
    final mod = (await fixture.load())['Game']!;
    for (final link in [r'C:\Pictures\a.png', 'https://a.org/"b"', '{en}']) {
      await fixture.library.updateModAsset(
          selectedMod: mod,
          oldAsset: mod.getAllAssets().single,
          assetType: AssetTypeEnum.image,
          newAssetUrl: link,
          renameFile: true);
      expect(fixture.log.last.message, contains("can't have quotes"));
      await fixture.library.updateUrlPrefixes(mod, [from], link, true);
      expect(fixture.log.last.message, contains("can't have quotes"));
      await fixture.container
          .read(bulkActionsProvider.notifier)
          .updateUrlPrefixesAllMods([mod], [from], link, true);
      expect(await json.readAsString(), before);
      await fixture.load();
    }
  });

  test('a change that fails leaves the definition complete', () async {
    final json = await fixture.entry('Saves/Game.json', [old]);
    final before = await json.readAsString();
    // Something else in place of the new file, as with a full disk.
    await Directory(stageOf(json).path).create();
    final mod = (await fixture.load())['Game']!;
    expect(await fixture.library.renameMod(mod, 'New'), isFalse);
    await fixture.library.updateUrlPrefixes(mod, [from], to, true);
    expect(await json.readAsString(), before);
  });

  test('a long name is no problem, and permissions stay', () async {
    final name = 'n' * 249;
    final json = await fixture.entry('Saves/$name.json', [old]);
    await Process.run('chmod', ['664', json.path]);
    final mod = (await fixture.load())[name]!;
    expect(await fixture.library.renameMod(mod, 'New'), isTrue);
    expect(await json.readAsString(), contains('"New"'));
    expect((await json.stat()).mode & 0x1ff, 0x1b4);
  }, skip: Platform.isWindows ? 'chmod' : false);

  test('a read-only definition stays as it is', () async {
    final json = await fixture.entry('Saves/Game.json', [old]);
    final before = await json.readAsString();
    final mod = (await fixture.load())['Game']!;
    await Process.run('chmod', ['444', json.path]);
    expect(await fixture.library.renameMod(mod, 'New'), isFalse);
    expect(await json.readAsString(), before);
    expect(await json.parent.list().length, 1);
  }, skip: Platform.isWindows ? 'chmod' : false);

  test('a linked definition stays a link', () async {
    final json = await fixture.entry('Elsewhere/Game.json', [old]);
    final link = await Link(fixture.file('Saves/Game.json').path)
        .create(json.path);
    final mod = (await fixture.load())['Game']!;
    expect(await fixture.library.renameMod(mod, 'New'), isTrue);
    expect(await FileSystemEntity.isLink(link.path), isTrue);
    expect(await json.readAsString(), contains('"New"'));
  }, skip: Platform.isWindows ? 'Links need special rights' : false);

  test('the app is busy while an entry changes', () async {
    await fixture.entry('Saves/Game.json', [old]);
    final mod = (await fixture.load())['Game']!;
    bool isBusy() => fixture.container.read(actionInProgressProvider);
    for (final change in [
      () => fixture.library.renameMod(mod, 'New'),
      () => fixture.library.updateUrlPrefixes(mod, [from], to, true),
      () => fixture.library.updateModAsset(
          selectedMod: mod,
          oldAsset: mod.getAllAssets().single,
          assetType: AssetTypeEnum.image,
          newAssetUrl: old,
          renameFile: true),
    ]) {
      final running = change();
      expect(isBusy(), isTrue);
      await running;
      expect(isBusy(), isFalse);
    }
  });

  group('"Save as mod"', () {
    test('keeps dots in the name', () async {
      await fixture.entry('Saves/Game.json', [old]);
      final save = (await fixture.load())['Game']!;
      final folder = p.join(fixture.root.path, 'Mods', 'Workshop');
      for (final (typed, file) in [
        ('Game v1.5', 'Game v1.5.json'),
        ('Game v1.6.JSON', 'Game v1.6.json'),
        ('Plain', 'Plain.json'),
      ]) {
        await fixture.library.saveAsMod(save, folder, typed);
        expect(File(p.join(folder, file)).existsSync(), isTrue, reason: typed);
      }
      await fixture.library.saveAsMod(save, folder, '.json');
      expect(fixture.log.last.message, contains('file name is invalid'));
    });

    test('leaves the selection in the tab that is shown', () async {
      await fixture.entry('Saves/Game.json', [old]);
      final container = fixture.container;
      container.read(selectedModTypeProvider.notifier).state = ModTypeEnum.save;
      final save = (await fixture.load())['Game']!;
      fixture.library.setSelectedMod(save);
      await fixture.library.saveAsMod(
          save, p.join(fixture.root.path, 'Mods', 'Workshop'), 'Copy');
      expect(container.read(selectedModProvider)?.jsonFilePath,
          save.jsonFilePath);
      container.read(selectedModTypeProvider.notifier).state = ModTypeEnum.mod;
      await fixture.library.saveAsMod(
          save, p.join(fixture.root.path, 'Mods', 'Workshop'), 'Another');
      expect(container.read(selectedModProvider)?.jsonFileName, 'Another');
    });

    test('never replaces an image', () async {
      await fixture.entry('Saves/Game.json', [old]);
      await fixture.file('Saves/Game.png').writeAsString('mine');
      final save = (await fixture.load())['Game']!;
      final other =
          await fixture.file('Mods/Workshop/New.png').writeAsString('other');
      await fixture.library.saveAsMod(save, other.parent.path, 'New');
      expect(await other.readAsString(), 'other');
      expect(await fixture.file('Mods/Workshop/New.json').exists(), isFalse);
      expect(fixture.log.last.message, contains('New.png'));
    });
  });

  test('the folder filter works on saved objects', () async {
    await fixture.set({'showSavedObjects': true});
    await fixture.entry('Saves/Saved Objects/Blue/Dice.json', []);
    await fixture.entry('Saves/Saved Objects/Red/Card.json', []);
    await fixture.load();
    final container = fixture.container;
    container.read(selectedModTypeProvider.notifier).state =
        ModTypeEnum.savedObject;
    expect(container.read(filteredModsProvider), hasLength(2));
    container
        .read(sortAndFilterProvider.notifier)
        .addFilteredFolder('Red', ModTypeEnum.savedObject);
    expect(container.read(filteredModsProvider).single.jsonFileName, 'Card');
    expect(File(container.read(filteredModsProvider).single.jsonFilePath)
        .existsSync(), isTrue);
  });
}
