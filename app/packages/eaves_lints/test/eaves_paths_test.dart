import 'package:eaves_lints/src/eaves_paths.dart';
import 'package:test/test.dart';

EavesFileInfo _file(String relative) => EavesFileInfo.fromPath('C:\\repo\\app\\lib\\${relative.replaceAll('/', r'\')}');

void main() {
  group('EavesFileInfo', () {
    test('identifica feature e camada', () {
      final info = _file('features/auth/domain/use_cases/sign_in_use_case.dart');
      expect(info.feature, 'auth');
      expect(info.layer, EavesLayer.domain);
      expect(info.isAppSource, isTrue);
    });

    test('ignora o design system e arquivos gerados', () {
      expect(EavesFileInfo.fromPath('/repo/app/packages/eaves_design_system/lib/src/x.dart').isAppSource, isFalse);
      expect(_file('features/auth/data/models/profile_model.g.dart').isAppSource, isFalse);
    });

    test('reconhece presentation/providers', () {
      expect(_file('features/auth/presentation/providers/auth_providers.dart').isPresentationProvider, isTrue);
      expect(_file('features/auth/presentation/screens/sign_in_screen.dart').isPresentationProvider, isFalse);
    });
  });

  group('layerViolation', () {
    test('domínio não importa Flutter, Dio nem outras camadas', () {
      final domain = _file('features/auth/domain/entities/auth_user.dart');
      expect(layerViolation(domain, 'package:flutter/widgets.dart'), isNotNull);
      expect(layerViolation(domain, 'package:dio/dio.dart'), isNotNull);
      expect(layerViolation(domain, 'package:eaves/features/auth/data/models/profile_model.dart'), isNotNull);
      expect(layerViolation(domain, 'package:eaves/core/error/result.dart'), isNull);
      expect(layerViolation(domain, 'package:meta/meta.dart'), isNull);
    });

    test('telas não importam dados; providers podem', () {
      final screen = _file('features/auth/presentation/screens/sign_in_screen.dart');
      final providers = _file('features/auth/presentation/providers/auth_providers.dart');
      const dataImport = 'package:eaves/features/auth/data/repositories/auth_repository_impl.dart';
      expect(layerViolation(screen, dataImport), isNotNull);
      expect(layerViolation(providers, dataImport), isNull);
    });

    test('dados não importam apresentação', () {
      final data = _file('features/auth/data/repositories/auth_repository_impl.dart');
      expect(layerViolation(data, 'package:eaves/features/auth/presentation/providers/auth_providers.dart'), isNotNull);
    });

    test('de outra feature só se usa o domínio ou os providers', () {
      final home = _file('features/home/presentation/screens/home_screen.dart');
      expect(layerViolation(home, 'package:eaves/features/surveys/domain/entities/phq_question.dart'), isNull);
      expect(
        layerViolation(home, 'package:eaves/features/surveys/presentation/providers/survey_providers.dart'),
        isNull,
      );
      expect(layerViolation(home, 'package:eaves/features/surveys/presentation/screens/phq_screen.dart'), isNotNull);
      expect(layerViolation(home, 'package:eaves/features/surveys/presentation/widgets/answer_button.dart'), isNotNull);
      expect(layerViolation(home, 'package:eaves/features/surveys/data/models/phq_question_model.dart'), isNotNull);
    });

    test('dados de uma feature não usam providers de outra', () {
      final data = _file('features/home/data/data_sources/x_data_source.dart');
      expect(layerViolation(data, 'package:eaves/features/auth/presentation/providers/auth_providers.dart'), isNotNull);
    });
  });
}
