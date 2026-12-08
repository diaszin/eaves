import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/auth/domain/entities/auth_user.dart';

part 'auth_session.freezed.dart';

/// Sessão autenticada.
@freezed
abstract class AuthSession with _$AuthSession {
  /// Cria a sessão.
  const factory AuthSession({required String accessToken, required DateTime expiresAt, required AuthUser user}) =
      _AuthSession;

  const AuthSession._();

  /// Se a sessão expirou em [now].
  bool isExpiredAt(DateTime now) => !expiresAt.isAfter(now);
}
