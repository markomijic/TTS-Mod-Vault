import 'dart:convert' show LineSplitter, utf8;
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/library/mod.dart' show AudioAssetVisibility;
import 'package:tts_mod_vault/src/storage/data_folder.dart';
import 'package:tts_mod_vault/src/storage/storage.dart';
import 'package:tts_mod_vault/src/storage/usual_data_folder.dart';

void main() {
  late Directory root;
  late String earlier, path;
  late DataFolder folder;

  File old(String name) => File(p.join(earlier, name));
  File current(String name) => File(p.join(path, name));

  Map<String, String> contents(String folder) => {
        for (final file in Directory(folder).listSync().whereType<File>())
          p.basename(file.path): String.fromCharCodes(file.readAsBytesSync()),
      };

  /// In a process of its own, because locks don't count within one.
  Future<Process> runDart(String code, List<String> arguments) async {
    final script = File(p.join(root.path, 'script.dart'));
    await script.writeAsString(code);
    return Process.start(
        p.join(Platform.environment['FLUTTER_ROOT']!, 'bin', 'cache',
            'dart-sdk', 'bin', Platform.isWindows ? 'dart.exe' : 'dart'),
        [
          '--packages=${p.absolute('.dart_tool', 'package_config.json')}',
          script.path,
          ...arguments,
        ]);
  }

  /// What 2.1 leaves.
  Future<void> makeEarlier({String mods = '/m'}) async {
    Hive.init(earlier);
    await (await Hive.openBox<String>('AppData')).putAll(
        {'ModsDir': mods, 'TTSModVaultSettings': '{"concurrentDownloads":7}'});
    await (await Hive.openBox<String>('ModMetadata'))
        .put('Game_ShowAudioAssets', 'alwaysHide');
    await (await Hive.openBox<int>('BackupCache')).put('a|1|2', 3);
    await (await Hive.openBox<dynamic>('ModUrls'))
        .put('Game', {'https://example.org/a': 'URL'});
    await Hive.close();
  }

  Future<Storage> open() async {
    Hive.init(path);
    final storage = Storage(earlierFolder: folder.earlier);
    await storage.initializeStorage();
    return storage;
  }

  Future<void> expectEverything() async {
    final storage = await open();
    expect(storage.getModsDir(), '/m');
    expect(storage.getSettings(), {'concurrentDownloads': 7});
    expect(storage.getAllModAudioPreferences(),
        {'Game': AudioAssetVisibility.alwaysHide});
    expect((await Hive.openBox<int>('BackupCache')).toMap(), {'a|1|2': 3});
    await Hive.close();
  }

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-data-');
    earlier = p.join(root.path, 'Documents', 'TTS Mod Vault');
    path = p.join(root.path, 'Support', 'TTS Mod Vault');
    folder = DataFolder(path, earlier: () async => earlier);
    addTearDown(() async {
      await Hive.close();
      await root.delete(recursive: true);
    });
  });

  test('copies what 2.1 has once, and leaves its files as they were', () async {
    await makeEarlier();
    final before = contents(earlier);
    await folder.prepare();
    expect(contents(path).keys, isNot(contains('modurls.hive')));
    await expectEverything();
    expect(contents(earlier), before);

    // Later changes in either place stay there.
    final storage = await open();
    await storage.saveModsDir('/new');
    await Hive.close();
    await makeEarlier(mods: '/old');
    await folder.prepare();
    expect((await open()).getModsDir(), '/new');
  });

  test('starts empty when there is nothing to copy', () async {
    for (final nothing in [null, p.join(root.path, 'none'), root.path]) {
      final folder = DataFolder(path, earlier: () async => nothing);
      await folder.prepare();
      expect(contents(path).keys, ['copying.lock']);
    }
    expect((await open()).getModsDir(), isNull);
  });

  test('an interrupted copy starts again', () async {
    await makeEarlier();
    final files = ['modmetadata.hive', 'backupcache.hive', 'appdata.hive'];
    // The crash comes after `copied` files, and after the rename of `renamed`.
    for (final (copied, renamed) in [(0, 0), (2, 0), (3, 0), (3, 1), (3, 2)]) {
      await Directory(path).create(recursive: true);
      for (final (i, name) in files.indexed) {
        if (i < renamed) {
          await old(name).copy(current(name).path);
        } else if (i < copied) {
          await old(name).copy(current('$name.copy').path);
        } else if (i == copied) {
          await current('$name.copy').writeAsString('half');
        }
      }
      await folder.prepare();
      await expectEverything();
      expect(contents(path).keys.where((name) => name.endsWith('.copy')),
          isEmpty);
      await Directory(path).delete(recursive: true);
    }
  });

  test('nothing is used until everything could be read', () async {
    Future<void> expectFailure(DataFolder folder) async {
      await expectLater(folder.prepare(), throwsA(isA<CopyFailed>()));
      expect(contents(path).keys, isNot(contains('appdata.hive')));
    }

    await expectFailure(DataFolder(path,
        earlier: () => throw const FileSystemException('Offline')));
    // Anything but "not found" is a failure, also when exists() says false.
    final odd = await File(p.join(root.path, 'odd')).create();
    expect(await Directory(odd.path).exists(), isFalse);
    await expectFailure(DataFolder(path, earlier: () async => odd.path));
    await makeEarlier();
    // Reading a folder fails, like a file that OneDrive can't download.
    await old('appdata.hive').rename(old('kept').path);
    await Directory(old('appdata.hive').path).create();
    await expectFailure(folder);
    await Directory(old('appdata.hive').path).delete();
    await old('.appdata.hive.icloud').writeAsString('');
    await old('appdata.hivec').writeAsString('half');
    await expectFailure(folder);

    await old('kept').rename(old('appdata.hive').path);
    await folder.prepare();
    await expectEverything();
  });

  test('starting empty is final, and keeps what another copy put there',
      () async {
    await makeEarlier();
    await folder.startEmpty();
    await folder.prepare();
    expect((await open()).getModsDir(), isNull);
    await Hive.close();
    await Directory(path).delete(recursive: true);
    await folder.prepare();
    await folder.startEmpty();
    await expectEverything();
  });

  test('a missing drive is not the same as no documents', () async {
    final home = p.join(root.path, 'home');
    final documents = p.join(home, 'Documents');
    await Directory(home).create();
    await checkDocuments(home, home);
    await checkDocuments(documents, home);
    // An invalid setting on Linux gives this. The working folder is in the home.
    await checkDocuments('no such folder', p.dirname(p.current));
    final elsewhere = p.join(root.path, 'drive', 'Documents');
    await expectLater(checkDocuments(elsewhere, home),
        throwsA(isA<FileSystemException>()));
    await Link(documents).create(elsewhere);
    for (final path in [documents, p.join(documents, 'Mine')]) {
      await expectLater(
          checkDocuments(path, home), throwsA(isA<FileSystemException>()));
    }
    await Directory(elsewhere).create(recursive: true);
    await checkDocuments(documents, home);

    // The app's own folder can be a link too.
    final link = await Link(p.join(root.path, 'link')).create(earlier);
    final linked = DataFolder(path, earlier: () async => link.path);
    await expectLater(linked.prepare(), throwsA(isA<CopyFailed>()));
    await makeEarlier();
    await linked.prepare();
    await expectEverything();
  }, skip: Platform.isWindows ? 'Links need extra rights' : false);

  test('takes a file that Hive was about to put in place', () async {
    await makeEarlier();
    await old('appdata.hive').rename(old('appdata.hivec').path);
    await folder.prepare();
    await folder.prepare();
    await expectEverything();
  });

  test('waits for an open earlier version, and ignores what a crash left',
      () async {
    await makeEarlier();
    await old('appdata.lock').writeAsString('{}');
    final other = await runDart('''
import 'dart:io';
Future<void> main(List<String> files) async {
  final lock = await File(files.single).open(mode: FileMode.write);
  await lock.lock();
  print('locked');
  await stdin.first;
}''', [old('appdata.lock').path]);
    await other.stdout
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .first;
    await expectLater(folder.prepare(), throwsA(isA<DataInUse>()));
    expect(contents(path).keys, ['copying.lock']);
    other.kill(ProcessSignal.sigkill);
    await other.exitCode;
    await folder.prepare();
    await expectEverything();
  });

  test('copies of the app that start together make one good copy', () async {
    await makeEarlier();
    final apps = [
      for (var i = 0; i < 4; i++)
        await runDart('''
import 'package:tts_mod_vault/src/storage/data_folder.dart';
Future<void> main(List<String> folders) =>
    DataFolder(folders[0], earlier: () async => folders[1]).prepare();
''', [path, earlier]),
    ];
    for (final app in apps) {
      final errors = await app.stderr.transform(utf8.decoder).join();
      expect(await app.exitCode, 0, reason: errors);
    }
    await expectEverything();
  });

  test('clearing the cache removes the link cache in the earlier folder',
      () async {
    await makeEarlier();
    await folder.prepare();
    await (await open()).clearAllModData();
    expect(contents(earlier).keys, {
      'appdata.hive', 'modmetadata.hive', 'backupcache.hive', //
    });
  });

  test('the place does not depend on the build', () {
    String of(String system, Map<String, String> environment) =>
        supportFolder(system, environment);
    expect(of('windows', {'APPDATA': r'C:\Users\a\AppData\Roaming'}),
        r'C:\Users\a\AppData\Roaming');
    expect(of('macos', {'HOME': '/Users/a'}),
        p.join('/Users/a', 'Library', 'Application Support'));
    expect(of('linux', {'HOME': '/home/a', 'XDG_DATA_HOME': ''}),
        p.join('/home/a', '.local', 'share'));
    expect(of('linux', {'HOME': '/home/a', 'XDG_DATA_HOME': '/data'}), '/data');
    expect(() => of('macos', {}), throwsStateError);
  });

  test('a problem with the new folder is not a failed copy', () async {
    final root = await Directory.systemTemp.createTemp('vault-folder-');
    addTearDown(() => root.delete(recursive: true));
    final file = await File(p.join(root.path, 'file')).create();
    var copies = 0;
    final folder = DataFolder(p.join(file.path, 'TTS Mod Vault'),
        earlier: () async {
      copies++;
      return null;
    });
    await expectLater(folder.prepare(), throwsA(isA<FileSystemException>()));
    await expectLater(folder.startEmpty(), throwsA(isA<FileSystemException>()));
    expect(copies, 0);
  });
}
