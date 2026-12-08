import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Carrega as fontes reais do pacote (Manrope e Open Sans) antes dos testes,
/// para que os goldens mostrem a tipografia correta em vez da fonte Ahem.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();

  final manifest = await rootBundle.loadString('FontManifest.json');
  final fonts = json.decode(manifest) as List<dynamic>;
  for (final font in fonts.cast<Map<String, dynamic>>()) {
    final family = font['family'] as String;
    final assets = (font['fonts'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map((entry) => entry['asset'] as String)
        .toList();
    // Registra também o nome qualificado usado por `TextStyle(package: ...)`.
    final names = <String>{family, if (!family.startsWith('packages/')) 'packages/eaves_design_system/$family'};
    for (final name in names) {
      final loader = FontLoader(name);
      for (final asset in assets) {
        loader.addFont(rootBundle.load(asset));
      }
      await loader.load();
    }
  }

  await testMain();
}
