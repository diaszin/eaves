import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/features/appointments/data/data_sources/appointment_remote_data_source.dart';
import 'package:eaves/features/appointments/data/data_sources/employee_remote_data_source.dart';
import 'package:eaves/features/appointments/data/repositories/appointment_repository_impl.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/domain/repositories/appointment_repository.dart';
import 'package:eaves/features/appointments/domain/use_cases/cancel_appointment_use_case.dart';
import 'package:eaves/features/appointments/domain/use_cases/create_appointment_use_case.dart';
import 'package:eaves/features/appointments/domain/use_cases/get_available_slots_use_case.dart';
import 'package:eaves/features/appointments/domain/use_cases/get_my_appointments_use_case.dart';
import 'package:eaves/features/appointments/domain/use_cases/get_professionals_use_case.dart';

// Composição de dependências da feature appointments (data → domain).

/// Repositório de consultas.
final appointmentRepositoryProvider = Provider<AppointmentRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AppointmentRepositoryImpl(AppointmentRemoteDataSource(dio), EmployeeRemoteDataSource(dio));
});

/// Listar profissionais.
final getProfessionalsUseCaseProvider = Provider(
  (ref) => GetProfessionalsUseCase(ref.watch(appointmentRepositoryProvider)),
);

/// Horários livres.
final getAvailableSlotsUseCaseProvider = Provider(
  (ref) => GetAvailableSlotsUseCase(ref.watch(appointmentRepositoryProvider)),
);

/// Agendar.
final createAppointmentUseCaseProvider = Provider(
  (ref) => CreateAppointmentUseCase(ref.watch(appointmentRepositoryProvider)),
);

/// Minhas consultas.
final getMyAppointmentsUseCaseProvider = Provider(
  (ref) => GetMyAppointmentsUseCase(ref.watch(appointmentRepositoryProvider)),
);

/// Cancelar.
final cancelAppointmentUseCaseProvider = Provider(
  (ref) => CancelAppointmentUseCase(ref.watch(appointmentRepositoryProvider)),
);

// Consultas de leitura (equivalentes às query keys do app RN).

/// Profissionais disponíveis (`["employees", "professionals"]`).
final professionalsProvider = FutureProvider.autoDispose<List<Professional>>(
  (ref) async => (await ref.watch(getProfessionalsUseCaseProvider).call()).getOrThrow(),
);

/// Consultas do usuário (`["appointments", "view"]`).
final myAppointmentsProvider = FutureProvider.autoDispose<List<Appointment>>(
  (ref) async => (await ref.watch(getMyAppointmentsUseCaseProvider).call()).getOrThrow(),
);

/// Parâmetros da busca de horários.
typedef SlotQuery = ({int professionalId, DateTime day});

/// Horários livres de um profissional em um dia.
final availableSlotsProvider = FutureProvider.autoDispose.family<List<AvailableSlot>, SlotQuery>(
  (ref, query) async =>
      (await ref.watch(getAvailableSlotsUseCaseProvider).call(professionalId: query.professionalId, day: query.day))
          .getOrThrow(),
);
