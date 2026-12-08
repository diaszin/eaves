import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/appointments/data/models/professional_model.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/value_objects/appointment_status.dart';

part 'appointment_model.g.dart';

/// Item de `GET /appointments`.
@JsonSerializable(createToJson: false)
class AppointmentModel {
  /// Cria o modelo.
  const AppointmentModel({
    required this.id,
    required this.initialDate,
    required this.endDate,
    this.status,
    this.professional,
  });

  /// Converte do JSON.
  factory AppointmentModel.fromJson(Map<String, dynamic> json) => _$AppointmentModelFromJson(json);

  /// Id.
  final int id;

  /// `scheduled` | `cancelled`.
  final String? status;

  /// Início (ISO 8601).
  final DateTime initialDate;

  /// Fim (ISO 8601).
  final DateTime endDate;

  /// Profissional.
  final ProfessionalModel? professional;

  /// Converte para entidade (datas no fuso local).
  Appointment toEntity() => Appointment(
    id: id,
    status: AppointmentStatus.fromApi(status),
    initialDate: initialDate.toLocal(),
    endDate: endDate.toLocal(),
    professionalName: professional?.profile?.fullname ?? '',
  );
}
