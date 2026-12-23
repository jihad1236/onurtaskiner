import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Fails when a file imports something its layer must not depend on.
void main() {
  List<String> violations(String layer, List<String> forbidden) {
    final files = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.contains('/$layer/'));

    return [
      for (final file in files)
        for (final line in file.readAsLinesSync())
          if (line.startsWith('import ') && forbidden.any(line.contains))
            '${file.path}: $line',
    ];
  }

  test('domain is plain Dart and knows no outer layer', () {
    expect(
      violations('domain', [
        'package:flutter',
        'package:dio',
        'package:shared_preferences',
        '/data/',
        '/presentation/',
      ]),
      isEmpty,
    );
  });

  test('data does not depend on presentation or state management', () {
    expect(violations('data', ['/presentation/', 'riverpod']), isEmpty);
  });

  test('screens and widgets do not reach into data', () {
    expect(violations('screens', ['/data/', 'package:dio']), isEmpty);
    expect(violations('widgets', ['/data/', 'package:dio']), isEmpty);
  });
}
