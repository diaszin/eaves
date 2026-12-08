import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';

part 'sign_up_data.freezed.dart';

/// Dados do cadastro (os campos numéricos vão sem máscara).
@freezed
abstract class SignUpData with _$SignUpData {
  /// Cria os dados.
  const factory SignUpData({
    required String fullName,
    required String email,
    required String password,
    required DateTime birthDate,
    required String document,
    required Race race,
    required IncomeBracket incomeBracket,
    required String emergencyPhone,
    required String cep,
  }) = _SignUpData;
}
