import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Cancela uma consulta.
class CancelAppointmentUseCase {
  /// Cria o caso de uso.
  const CancelAppointmentUseCase(this._repository);

  final AppointmentRepository _repository;

  /// Executa.
  Future<Result<void>> call(int appointmentId) => _repository.cancel(appointmentId);
}
