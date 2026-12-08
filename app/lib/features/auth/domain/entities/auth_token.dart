import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_token.freezed.dart';

/// Token emitido pela API no login.
@freezed
abstract class AuthToken with _$AuthToken {
  /// Cria o token.
  const factory AuthToken({required String accessToken, required int expiresInSeconds}) = _AuthToken;
}
