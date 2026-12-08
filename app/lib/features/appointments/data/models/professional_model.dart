import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/appointments/domain/entities/professional.dart';

part 'professional_model.g.dart';

/// Item de `GET /employees?role=trainee`.
@JsonSerializable(createToJson: false)
class ProfessionalModel {
  /// Cria o modelo.
  const ProfessionalModel({required this.id, this.profile});

  /// Converte do JSON.
  factory ProfessionalModel.fromJson(Map<String, dynamic> json) => _$ProfessionalModelFromJson(json);

  /// Id.
  final int id;

  /// Perfil.
  final PersonNameModel? profile;

  /// Converte para entidade.
  Professional toEntity() => Professional(id: id, fullName: profile?.fullname ?? '');
}

/// Perfil resumido (`{fullname}`).
@JsonSerializable(createToJson: false)
class PersonNameModel {
  /// Cria o modelo.
  const PersonNameModel({this.fullname});

  /// Converte do JSON.
  factory PersonNameModel.fromJson(Map<String, dynamic> json) => _$PersonNameModelFromJson(json);

  /// Nome completo.
  final String? fullname;
}
