import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';

part 'sign_up_request_model.g.dart';

/// Corpo de `POST /auth/signup`.
@JsonSerializable(createFactory: false)
class SignUpRequestModel {
  /// Cria o modelo.
  const SignUpRequestModel({
    required this.email,
    required this.password,
    required this.fullname,
    required this.birthDate,
    required this.document,
    required this.race,
    required this.incomeBraket,
    required this.emergencyPhone,
    required this.cep,
  });

  /// Converte da entidade.
  factory SignUpRequestModel.fromEntity(SignUpData data) => SignUpRequestModel(
    email: data.email.trim(),
    password: data.password,
    fullname: data.fullName.trim(),
    birthDate: data.birthDate.toUtc().toIso8601String(),
    document: data.document,
    race: data.race.apiValue,
    incomeBraket: data.incomeBracket.apiValue,
    emergencyPhone: data.emergencyPhone,
    cep: data.cep,
  );

  /// E-mail.
  final String email;

  /// Senha.
  final String password;

  /// Nome completo.
  final String fullname;

  /// Data de nascimento (ISO).
  final String birthDate;

  /// CPF (só dígitos).
  final String document;

  /// Raça.
  final String race;

  /// Faixa de renda (grafia da API).
  final String incomeBraket;

  /// Telefone (só dígitos).
  final String emergencyPhone;

  /// CEP (só dígitos).
  final String cep;

  /// Converte para JSON.
  Map<String, dynamic> toJson() => _$SignUpRequestModelToJson(this);
}
