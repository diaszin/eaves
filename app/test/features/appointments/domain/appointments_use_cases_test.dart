import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';
import 'package:eaves/features/appointments/domain/use_cases/create_appointment_use_case.dart';
import 'package:eaves/features/appointments/domain/use_cases/get_my_appointments_use_case.dart';
import 'package:eaves/features/appointments/domain/value_objects/appointment_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements AppointmentRepository {}

Appointment _appointment(int id, DateTime start, {AppointmentStatus status = AppointmentStatus.scheduled}) =>
    Appointment(
      id: id,
      status: status,
      initialDate: start,
      endDate: start.add(const Duration(hours: 1)),
      professionalName: 'Ana',
    );

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  group('CreateAppointmentUseCase', () {
    test('sem horário retorna erro de validação sem chamar a API', () async {
      final result = await CreateAppointmentUseCase(repository)(
        professionalId: 1,
        day: DateTime(2026, 12, 9),
        slot: null,
      );
      expect(result.failureOrNull, isA<ValidationFailure>());
      verifyZeroInteractions(repository);
    });

    test('combina o dia escolhido com o início do horário', () async {
      when(() => repository.create(professionalId: 3, start: DateTime(2026, 12, 9, 14, 30)))
          .thenAnswer((_) async => const Result.ok(null));

      final result = await CreateAppointmentUseCase(repository)(
        professionalId: 3,
        day: DateTime(2026, 12, 9),
        slot: const AvailableSlot(startTime: '14:30', endTime: '15:30'),
      );

      expect(result.isOk, isTrue);
    });
  });

  test('GetMyAppointmentsUseCase ordena da mais próxima para a mais distante', () async {
    when(repository.getMine).thenAnswer(
      (_) async =>
          Result.ok(<Appointment>[_appointment(2, DateTime(2026, 12, 20)), _appointment(1, DateTime(2026, 12, 10))]),
    );
    final result = await GetMyAppointmentsUseCase(repository)();
    expect(result.valueOrNull!.map((a) => a.id), <int>[1, 2]);
  });

  group('Appointment.canCancelAt', () {
    final now = DateTime(2026, 12, 8, 10);

    test('agendada e futura pode cancelar', () {
      expect(_appointment(1, now.add(const Duration(hours: 2))).canCancelAt(now), isTrue);
    });

    test('cancelada ou já encerrada não pode', () {
      expect(
        _appointment(1, now.add(const Duration(hours: 2)), status: AppointmentStatus.cancelled).canCancelAt(now),
        isFalse,
      );
      expect(_appointment(1, now.subtract(const Duration(hours: 2))).canCancelAt(now), isFalse);
    });
  });
}
