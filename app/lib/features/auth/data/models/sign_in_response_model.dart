import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/auth/domain/entities/auth_token.dart';

part 'sign_in_response_model.g.dart';

/// Resposta de `POST /auth/login` e `POST /auth/microsoft`.
@JsonSerializable(createToJson: false)
class SignInResponseModel {
  /// Cria o modelo.
  const SignInResponseModel({required this.accessToken, required this.expires});

  /// Converte do JSON.
  factory SignInResponseModel.fromJson(Map<String, dynamic> json) => _$SignInResponseModelFromJson(json);

  /// JWT.
  @JsonKey(name: 'access_token')
  final String accessToken;

  /// Validade em segundos.
  final num expires;

  /// Converte para entidade.
  AuthToken toEntity() => AuthToken(accessToken: accessToken, expiresInSeconds: expires.toInt());
}
