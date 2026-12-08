import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';

part 'profile_update.freezed.dart';

/// Alteração parcial do perfil.
@freezed
abstract class ProfileUpdate with _$ProfileUpdate {
  /// Cria a alteração.
  const factory ProfileUpdate({
    String? email,
    String? fullName,
    DateTime? birthDate,
    IncomeBracket? incomeBracket,
    String? emergencyPhone,
    String? cep,
  }) = _ProfileUpdate;
}
