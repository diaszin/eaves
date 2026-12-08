import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

part 'profile_model.g.dart';

/// Resposta de `GET /auth/profile`.
@JsonSerializable(createToJson: false)
class ProfileModel {
  /// Cria o modelo.
  const ProfileModel({required this.id, required this.email, required this.role, required this.profile});

  /// Converte do JSON.
  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  /// Id.
  final int id;

  /// E-mail.
  final String email;

  /// Papel.
  final String? role;

  /// Dados pessoais.
  final ProfileDataModel? profile;

  /// Converte para entidade.
  UserProfile toEntity() => UserProfile(
    id: id,
    email: email,
    role: UserRole.fromApi(role),
    fullName: profile?.fullname ?? '',
    birthDate: profile?.birthDate == null ? null : DateTime.tryParse(profile!.birthDate!),
    document: profile?.document,
    race: Race.fromApi(profile?.race),
    incomeBracket: IncomeBracket.fromApi(profile?.incomeBraket),
    emergencyPhone: profile?.emergencyPhone,
    cep: profile?.cep,
  );
}

/// Dados pessoais dentro do perfil.
@JsonSerializable(createToJson: false)
class ProfileDataModel {
  /// Cria o modelo.
  const ProfileDataModel({
    this.fullname,
    this.birthDate,
    this.document,
    this.race,
    this.incomeBraket,
    this.emergencyPhone,
    this.cep,
  });

  /// Converte do JSON.
  factory ProfileDataModel.fromJson(Map<String, dynamic> json) => _$ProfileDataModelFromJson(json);

  /// Nome completo.
  final String? fullname;

  /// Data de nascimento (ISO).
  final String? birthDate;

  /// CPF.
  final String? document;

  /// Raça.
  final String? race;

  /// Faixa de renda (grafia da API).
  final String? incomeBraket;

  /// Telefone de emergência.
  final String? emergencyPhone;

  /// CEP.
  final String? cep;
}
