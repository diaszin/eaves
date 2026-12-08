import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Lista os profissionais.
class GetProfessionalsUseCase {
  /// Cria o caso de uso.
  const GetProfessionalsUseCase(this._repository);

  final AppointmentRepository _repository;

  /// Executa.
  Future<Result<List<Professional>>> call() => _repository.getProfessionals();
}
