import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Agenda uma consulta no horário escolhido.
class CreateAppointmentUseCase {
  /// Cria o caso de uso.
  const CreateAppointmentUseCase(this._repository);

  final AppointmentRepository _repository;

  /// Executa.
  Future<Result<void>> call({required int professionalId, required DateTime day, required AvailableSlot? slot}) async {
    if (slot == null) return const Result.err(ValidationFailure('Escolha um horário para continuar'));
    return _repository.create(professionalId: professionalId, start: slot.startOn(day));
  }
}
