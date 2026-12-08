import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

part 'auth_user.freezed.dart';

/// Usuário autenticado, a partir das claims do token.
@freezed
abstract class AuthUser with _$AuthUser {
  /// Cria o usuário.
  const factory AuthUser({required String id, required String fullName, required UserRole role}) = _AuthUser;

  const AuthUser._();

  /// Primeiro nome.
  String get firstName {
    final parts = fullName.trim().split(RegExp(r'\s+'));
    return parts.isEmpty ? '' : parts.first;
  }
}
