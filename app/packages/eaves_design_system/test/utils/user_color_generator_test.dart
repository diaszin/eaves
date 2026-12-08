import 'package:flutter_test/flutter_test.dart';

import 'package:eaves_design_system/eaves_design_system.dart';

void main() {
  group('UserColorGenerator', () {
    // Valores gerados pela implementação TypeScript original
    // (src/shared/user-color-generator.ts) para garantir paridade.
    const expected = <Object, String>{
      1: '#13247c',
      2: '#2d1579',
      3: '#1c1278',
      7: '#144280',
      42: '#155a7f',
      99: '#136a7c',
      123: '#126b81',
      1000: '#127382',
      'abc': '#29147b',
      'João': '#1d127d',
    };

    expected.forEach((id, hex) {
      test('gera $hex para "$id" como o app React Native', () {
        expect(UserColorGenerator.generateHex(id), hex);
      });
    });

    test('é determinístico', () {
      expect(UserColorGenerator.generate(42), UserColorGenerator.generate(42));
    });
  });
}
