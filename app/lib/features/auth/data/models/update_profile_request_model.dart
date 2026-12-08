import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/auth/domain/entities/profile_update.dart';

part 'update_profile_request_model.g.dart';

/// Corpo de `PATCH /auth/profile` (só campos informados).
@JsonSerializable(createFactory: false, includeIfNull: false)
class UpdateProfileRequestModel {
  /// Cria o modelo.
  const UpdateProfileRequestModel({
    this.email,
    this.fullname,
    this.birthDate,
    this.incomeBraket,
    this.emergencyPhone,
    this.cep,
  });

  /// Converte da entidade.
  factory UpdateProfileRequestModel.fromEntity(ProfileUpdate update) => UpdateProfileRequestModel(
    email: update.email?.trim(),
    fullname: update.fullName?.trim(),
    birthDate: update.birthDate?.toUtc().toIso8601String(),
    incomeBraket: update.incomeBracket?.apiValue,
    emergencyPhone: update.emergencyPhone,
    cep: update.cep,
  );

  /// E-mail.
  final String? email;

  /// Nome completo.
  final String? fullname;

  /// Data de nascimento (ISO).
  final String? birthDate;

  /// Faixa de renda (grafia da API).
  final String? incomeBraket;

  /// Telefone.
  final String? emergencyPhone;

  /// CEP.
  final String? cep;

  /// Converte para JSON.
  Map<String, dynamic> toJson() => _$UpdateProfileRequestModelToJson(this);
}
