import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:tts_mod_vault/src/shared/platform/files.dart';

void main() {
  testWidgets('openFile passes an escaped absolute file URI to the launcher', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (
      call,
    ) async {
      calls.add(call);
      return true;
    });

    final path = p.join('assets', 'Žuti #1 100%.pdf');
    await openFile(path);

    expect(calls.single.method, 'launch');
    final uri = Uri.parse(calls.single.arguments['url'] as String);
    expect(uri.scheme, 'file');
    expect(uri.hasFragment, isFalse);
    expect(uri.toFilePath(), p.absolute(path));
  });
}
