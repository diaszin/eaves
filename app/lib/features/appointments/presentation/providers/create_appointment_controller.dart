import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';

/// Confirma um agendamento.
class CreateAppointmentController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Agenda [slot] no dia [day] com [professionalId].
  Future<void> submit({required int professionalId, required DateTime day, required AvailableSlot? slot}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(createAppointmentUseCaseProvider)
        .call(professionalId: professionalId, day: day, slot: slot);
    if (!ref.mounted) return;
    if (result.isOk) ref.invalidate(myAppointmentsProvider);
    state = result.toAsyncValue();
  }
}

/// Provider do [CreateAppointmentController].
final createAppointmentControllerProvider = AsyncNotifierProvider.autoDispose<CreateAppointmentController, void>(
  CreateAppointmentController.new,
);
