import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tts_mod_vault/src/library/loading/library_isolates.dart';
import 'package:tts_mod_vault/src/library/mod.dart';

void main() {
  late Directory root;

  setUp(() {
    root = Directory.systemTemp.createTempSync('vault-header-');
    addTearDown(() => root.deleteSync(recursive: true));
  });

  Future<InitialMod> read(
    String text, [
    ModTypeEnum type = ModTypeEnum.mod,
  ]) async {
    final file = File('${root.path}/Game.json');
    await file.writeAsString(text);
    final entries = await processInitialModsInIsolate(
      InitialModsIsolateData(jsonsPaths: [file.path], modType: type),
    );
    return entries.single;
  }

  test('a split UTF-8 title is decoded across the prefix boundary', () async {
    const start = '{"SaveName":"';
    final title = '${'a' * (1023 - start.length)}Žeton';
    final header = await read('$start$title","EpochTime":123}');
    expect(header.saveName, title);
    expect(header.dateTimeStamp, '123');
  });

  test(
    'a later epoch takes precedence only within the same ten lines',
    () async {
      const date = '"Date":"12/15/2025 13:15:00"';
      final first = '{"SaveName":"Title",$date,';
      final same = await read('${first.padRight(2048)}"EpochTime":123}');
      expect(same.dateTimeStamp, '123');
      final later = await read('$first${"\r\n" * 10}"EpochTime":456}');
      expect(later.dateTimeStamp, isNotNull);
      expect(later.dateTimeStamp, extractDateTimeStampFromString(date));
    },
  );

  test(
    'late names, saved objects and undated definitions retain their defaults',
    () async {
      final lateName = await read(
        '{"EpochTime":123,${" " * 2048}"SaveName":"Late"}',
      );
      expect(lateName.saveName, 'Late');
      expect(lateName.dateTimeStamp, '123');
      final saved = await read(
        '{"SaveName":"Ignored","EpochTime":123}',
        ModTypeEnum.savedObject,
      );
      expect(saved.saveName, 'Game');
      expect(saved.dateTimeStamp, '123');
      final undated = await read('{"SaveName":"No date"}');
      expect(undated.dateTimeStamp, isNull);
      expect(undated.saveName, 'No date');
    },
  );
}
