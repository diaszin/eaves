import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/network/dio_error_mapper.dart';
import 'package:eaves/features/appointments/data/data_sources/appointment_remote_data_source.dart';
import 'package:eaves/features/appointments/data/data_sources/employee_remote_data_source.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';

/// Implementação de [AppointmentRepository] sobre a API.
class AppointmentRepositoryImpl implements AppointmentRepository {
  /// Cria o repositório.
  const AppointmentRepositoryImpl(this._appointments, this._employees);

  final AppointmentRemoteDataSource _appointments;
  final EmployeeRemoteDataSource _employees;

  @override
  Future<Result<List<Professional>>> getProfessionals() =>
      guardRequest(() async => (await _employees.getTrainees()).map((model) => model.toEntity()).toList());

  @override
  Future<Result<List<AvailableSlot>>> getAvailableSlots({required int professionalId, required DateTime day}) =>
      guardRequest(
        () async => (await _appointments.getSlots(
          professionalId: professionalId,
          day: day,
        )).map((model) => model.toEntity()).toList(),
      );

  @override
  Future<Result<void>> create({required int professionalId, required DateTime start}) =>
      guardRequest(() => _appointments.create(professionalId: professionalId, start: start));

  @override
  Future<Result<List<Appointment>>> getMine() =>
      guardRequest(() async => (await _appointments.getMine()).map((model) => model.toEntity()).toList());

  @override
  Future<Result<void>> cancel(int appointmentId) => guardRequest(() => _appointments.cancel(appointmentId));
}
