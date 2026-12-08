import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';

/// Agenda e consultas.
abstract interface class AppointmentRepository {
  /// Profissionais disponíveis para atendimento.
  Future<Result<List<Professional>>> getProfessionals();

  /// Horários livres de [professionalId] no dia [day].
  Future<Result<List<AvailableSlot>>> getAvailableSlots({required int professionalId, required DateTime day});

  /// Agenda uma consulta.
  Future<Result<void>> create({required int professionalId, required DateTime start});

  /// Consultas do usuário.
  Future<Result<List<Appointment>>> getMine();

  /// Cancela uma consulta.
  Future<Result<void>> cancel(int appointmentId);
}
