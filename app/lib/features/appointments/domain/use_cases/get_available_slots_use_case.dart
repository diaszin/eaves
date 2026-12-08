import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Horários livres de um profissional em um dia.
class GetAvailableSlotsUseCase {
  /// Cria o caso de uso.
  const GetAvailableSlotsUseCase(this._repository);

  final AppointmentRepository _repository;

  /// Executa para a meia-noite local de [day].
  Future<Result<List<AvailableSlot>>> call({required int professionalId, required DateTime day}) =>
      _repository.getAvailableSlots(professionalId: professionalId, day: DateTime(day.year, day.month, day.day));
}
