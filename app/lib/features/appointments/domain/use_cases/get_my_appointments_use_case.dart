import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Consultas do usuário, da mais próxima para a mais distante.
class GetMyAppointmentsUseCase {
  /// Cria o caso de uso.
  const GetMyAppointmentsUseCase(this._repository);

  final AppointmentRepository _repository;

  /// Executa.
  Future<Result<List<Appointment>>> call() async => (await _repository.getMine()).map(
    (appointments) => <Appointment>[...appointments]..sort((a, b) => a.initialDate.compareTo(b.initialDate)),
  );
}
