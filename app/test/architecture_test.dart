import 'dart:io';

import 'package:eaves_lints/src/eaves_paths.dart';
import 'package:flutter_test/flutter_test.dart';

/// Garante a arquitetura mesmo sem o plugin do analyzer: mesma regra de
/// camadas do `eaves_lints` + convenções de nome por pasta.
void main() {
  final sources = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((file) => file.path.endsWith('.dart'))
      .where((file) => !file.path.endsWith('.g.dart') && !file.path.endsWith('.freezed.dart'))
      .toList();

  String relative(File file) => file.path.replaceAll(r'\', '/').replaceFirst(RegExp('^lib/'), '');

  test('há código para verificar', () => expect(sources, isNotEmpty));

  test('imports respeitam as fronteiras de camada e de feature', () {
    final importPattern = RegExp(r'''^\s*(?:import|export)\s+['"]([^'"]+)['"]''', multiLine: true);
    final violations = <String>[];
    for (final file in sources) {
      final info = EavesFileInfo.fromPath(File(file.path).absolute.path);
      for (final match in importPattern.allMatches(file.readAsStringSync())) {
        final reason = layerViolation(info, match.group(1)!);
        if (reason != null) violations.add('${relative(file)}: $reason');
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('nomes de arquivo seguem o papel da pasta', () {
    final rules = <RegExp, List<String>>{
      RegExp(r'^features/\w+/domain/use_cases/'): <String>['_use_case.dart'],
      RegExp(r'^features/\w+/presentation/screens/'): <String>['_screen.dart'],
      RegExp(r'^features/\w+/data/repositories/'): <String>['_repository_impl.dart', '_gateway_impl.dart'],
      RegExp(r'^features/\w+/domain/repositories/'): <String>['_repository.dart', '_gateway.dart'],
      RegExp(r'^features/\w+/data/models/'): <String>['_model.dart'],
    };
    final violations = <String>[];
    for (final file in sources) {
      final path = relative(file);
      final name = path.split('/').last;
      if (!RegExp(r'^[a-z0-9_]+\.dart$').hasMatch(name)) violations.add('$path: use snake_case');
      for (final entry in rules.entries) {
        if (entry.key.hasMatch(path) && !entry.value.any(name.endsWith)) {
          violations.add('$path: deveria terminar em ${entry.value.join(' ou ')}');
        }
      }
    }
    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('o domínio não depende de Flutter nem de pacotes de infraestrutura', () {
    // Coberto por layerViolation; este teste documenta a regra com um caso real.
    final domainFile = sources.firstWhere((file) => relative(file).contains('/domain/'));
    final info = EavesFileInfo.fromPath(domainFile.absolute.path);
    expect(layerViolation(info, 'package:flutter/widgets.dart'), isNotNull);
    expect(layerViolation(info, 'package:dio/dio.dart'), isNotNull);
  });
}
