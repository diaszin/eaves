import 'package:json_annotation/json_annotation.dart';

part 'stored_session_model.g.dart';

/// Sessão persistida sob a chave `auth.session` (mesmo formato do app RN).
@JsonSerializable()
class StoredSessionModel {
  /// Cria o modelo.
  const StoredSessionModel({required this.token, required this.expiresAt});

  /// Converte do JSON.
  factory StoredSessionModel.fromJson(Map<String, dynamic> json) => _$StoredSessionModelFromJson(json);

  /// JWT.
  final String token;

  /// Expiração em milissegundos desde a época.
  final int expiresAt;

  /// Converte para JSON.
  Map<String, dynamic> toJson() => _$StoredSessionModelToJson(this);
}
