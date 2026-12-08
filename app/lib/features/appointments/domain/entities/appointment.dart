import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/appointments/domain/value_objects/appointment_status.dart';

part 'appointment.freezed.dart';

/// Consulta do paciente.
@freezed
abstract class Appointment with _$Appointment {
  /// Cria a consulta.
  const factory Appointment({
    required int id,
    required AppointmentStatus status,
    required DateTime initialDate,
    required DateTime endDate,
    required String professionalName,
  }) = _Appointment;

  const Appointment._();

  /// Se ainda pode ser cancelada em [now] (agendada e não terminada).
  bool canCancelAt(DateTime now) => status == AppointmentStatus.scheduled && endDate.isAfter(now);
}
