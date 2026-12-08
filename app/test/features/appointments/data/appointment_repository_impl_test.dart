import 'package:dio/dio.dart';
import 'package:eaves/core/error/failure.dart';
import 'package:eaves/features/appointments/data/data_sources/appointment_remote_data_source.dart';
import 'package:eaves/features/appointments/data/data_sources/employee_remote_data_source.dart';
import 'package:eaves/features/appointments/data/models/appointment_model.dart';
import 'package:eaves/features/appointments/data/models/professional_model.dart';
import 'package:eaves/features/appointments/data/repositories/appointment_repository_impl.dart';
import 'package:eaves/features/appointments/domain/value_objects/appointment_status.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAppointments extends Mock implements AppointmentRemoteDataSource {}

class _MockEmployees extends Mock implements EmployeeRemoteDataSource {}

void main() {
  late _MockAppointments appointments;
  late _MockEmployees employees;
  late AppointmentRepositoryImpl repository;

  setUp(() {
    appointments = _MockAppointments();
    employees = _MockEmployees();
    repository = AppointmentRepositoryImpl(appointments, employees);
  });

  test('converte o JSON da API em entidades', () async {
    final model = AppointmentModel.fromJson(<String, dynamic>{
      'id': 5,
      'initialDate': '2026-12-09T17:00:00.000Z',
      'endDate': '2026-12-09T18:00:00.000Z',
      'professional': <String, dynamic>{
        'id': 9,
        'profile': <String, dynamic>{'fullname': 'Ana Souza'},
      },
    });
    when(appointments.getMine).thenAnswer((_) async => <AppointmentModel>[model]);

    final result = (await repository.getMine()).valueOrNull!.single;

    expect(result.id, 5);
    expect(result.status, AppointmentStatus.scheduled);
    expect(result.professionalName, 'Ana Souza');
    expect(result.initialDate.toUtc(), DateTime.utc(2026, 12, 9, 17));
  });

  test('profissionais sem perfil viram nome vazio', () async {
    when(employees.getTrainees).thenAnswer(
      (_) async => <ProfessionalModel>[
        ProfessionalModel.fromJson(<String, dynamic>{'id': 1}),
      ],
    );
    expect((await repository.getProfessionals()).valueOrNull!.single.fullName, '');
  });

  test('erro HTTP vira Failure com a mensagem da API', () async {
    final options = RequestOptions(path: '/appointments/1/cancel');
    when(() => appointments.cancel(1)).thenThrow(
      DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response<dynamic>(
          requestOptions: options,
          statusCode: 409,
          data: <String, dynamic>{'message': 'Consulta já cancelada'},
        ),
      ),
    );

    final failure = (await repository.cancel(1)).failureOrNull;

    expect(failure, isA<ValidationFailure>());
    expect(failure!.message, 'Consulta já cancelada');
  });

  test('falha de conexão vira NetworkFailure', () async {
    when(appointments.getMine).thenThrow(
      DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.connectionTimeout,
      ),
    );
    expect((await repository.getMine()).failureOrNull, isA<NetworkFailure>());
  });
}
