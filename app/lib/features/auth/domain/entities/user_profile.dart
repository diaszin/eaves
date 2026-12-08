import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

part 'user_profile.freezed.dart';

/// Perfil completo do usuário.
@freezed
abstract class UserProfile with _$UserProfile {
  /// Cria o perfil.
  const factory UserProfile({
    required int id,
    required String email,
    required UserRole role,
    required String fullName,
    DateTime? birthDate,
    String? document,
    Race? race,
    IncomeBracket? incomeBracket,
    String? emergencyPhone,
    String? cep,
  }) = _UserProfile;
}
