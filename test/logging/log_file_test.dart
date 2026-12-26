import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/logging/log_file.dart';

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('vault-log-');
    addTearDown(() => root.delete(recursive: true));
  });

  LogFile start({int maxBytes = 1024 * 1024}) =>
      LogFile(p.join(root.path, 'logs'), maxBytes: maxBytes);

  Map<String, String> files() => {
        for (final file
            in Directory(p.join(root.path, 'logs')).listSync().cast<File>())
          p.basename(file.path): file.readAsStringSync(),
      };

  test('keeps this run and the four before it, also after a quiet one',
      () async {
    for (var run = 1; run <= 7; run++) {
      start(); // Opened and closed without an entry. Must not move anything.
      final log = start()..write('run $run');
      await log.flush();
    }
    expect(files(), {
      'vault.log': 'run 7\n',
      'vault.1.log': 'run 6\n',
      'vault.2.log': 'run 5\n',
      'vault.3.log': 'run 4\n',
      'vault.4.log': 'run 3\n',
    });
  });

  test('lines that arrive during a write keep their order', () async {
    final log = start();
    final expected = StringBuffer();
    for (var i = 0; i < 3000; i++) {
      log.write('line $i é');
      expected.writeln('line $i é');
      if (i % 500 == 0) await Future<void>.delayed(Duration.zero);
    }
    await log.flush();
    expect(files(), {'vault.log': expected.toString()});
  });

  test('a full file loses its oldest whole entries and stays below the limit',
      () async {
    final log = start(maxBytes: 2000);
    for (var i = 0; i < 300; i++) {
      log.write('entry $i é\n    URL: $i');
      await log.flush();
      expect(await File(log.path).length(), lessThanOrEqualTo(2000));
    }
    final lines = files()['vault.log']!.trimRight().split('\n');
    expect(files(), hasLength(1));
    expect(lines.first, startsWith('entry '));
    expect(lines.last, '    URL: 299');
    final first = int.parse(lines.first.split(' ')[1]);
    expect(lines.length, (300 - first) * 2);
  });

  test('one large burst also stays below the limit', () async {
    final log = start(maxBytes: 2000);
    for (var i = 0; i < 1000; i++) {
      log.write('entry $i');
    }
    await log.flush();
    expect(await File(log.path).length(), lessThanOrEqualTo(2000));
    expect(files()['vault.log'], endsWith('entry 999\n'));
  });

  test('an entry above half the limit keeps its last lines', () async {
    final log = start(maxBytes: 2000)..write('before');
    await log.flush();
    log.write('large\n${[for (var i = 0; i < 300; i++) '    path $i'].join('\n')}');
    await log.flush();
    final text = files()['vault.log']!;
    expect(text.length, inInclusiveRange(900, 1000));
    expect(text, startsWith('    path '));
    expect(text, endsWith('    path 299\n'));
  });

  test('a folder that cannot be made loses lines without an error', () async {
    final blocker = File(p.join(root.path, 'logs'));
    await blocker.writeAsString('in the way');
    final log = start()..write('lost');
    await log.flush();
    expect(await blocker.readAsString(), 'in the way');
    await blocker.delete();
    log.write('kept');
    await log.flush();
    expect(files(), {'vault.log': 'kept\n'});
  });
}
