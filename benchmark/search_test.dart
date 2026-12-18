import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'search.dart' as search;

void main() {
  test('search profile exercises the full matrix on a small library', () async {
    final results = <String, Set<int>>{};
    final counts = <String, int>{};
    await search.profile(1000, (line) {
      final row = jsonDecode(line) as List;
      expect(row.removeAt(0), "mixed");
      expect(row.first, 1000);
      final label = row[2] as String;
      expect(results.putIfAbsent(label, () => {}).add(row[1] as int), isTrue);
      expect(counts.putIfAbsent(label, () => row[3] as int), row[3]);
    });
    expect(results.length, 13);
    for (final trials in results.values) {
      expect(trials, List.generate(20, (i) => i).toSet());
    }
    expect(counts, {
      'broad': 1000,
      'region': 116,
      'rare': 2,
      'absent': 0,
      'clear': 1000,
      'created': 1000,
      'broadCreated': 1000,
      'modified': 1000,
      'missingSort': 1000,
      'missing': 666,
      'combined': 34,
      'folder': 100,
      'backup': 250,
    });
  });
}
