import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';

/// Cancela uma consulta específica.
class CancelAppointmentController extends AsyncNotifier<void> {
  /// Cria o controller de [appointmentId].
  CancelAppointmentController(this.appointmentId);

  /// Consulta alvo.
  final int appointmentId;

  @override
  Future<void> build() async {}

  /// Cancela.
  Future<void> cancel() async {
    state = const AsyncLoading();
    final result = await ref.read(cancelAppointmentUseCaseProvider).call(appointmentId);
    if (!ref.mounted) return;
    if (result.isOk) ref.invalidate(myAppointmentsProvider);
    state = result.toAsyncValue();
  }

  /// Volta ao estado inicial (descarta erro anterior).
  void reset() => state = const AsyncData<void>(null);
}

/// Provider do [CancelAppointmentController], por consulta.
final cancelAppointmentControllerProvider = AsyncNotifierProvider.autoDispose
    .family<CancelAppointmentController, void, int>(CancelAppointmentController.new);
