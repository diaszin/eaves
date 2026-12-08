import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';
import 'package:eaves/features/home/presentation/widgets/appointment_summary_card.dart';

/// "Seus agendamentos".
class RecentAppointmentsSection extends ConsumerWidget {
  /// Cria a seção.
  const RecentAppointmentsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appointments = ref.watch(myAppointmentsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: EavesSpacing.sm,
      children: <Widget>[
        const EavesText('Seus agendamentos', variant: EavesTextVariant.title, tone: EavesTextTone.inkStrong),
        switch (appointments) {
          AsyncData(:final value) when value.isEmpty => const EavesEmptyState(
            message: 'Nenhum agendamento',
            icon: Icons.event_available_outlined,
          ),
          AsyncData(:final value) => EavesStaggeredList(
            children: <Widget>[
              for (final appointment in value)
                AppointmentSummaryCard(key: ValueKey<int>(appointment.id), appointment: appointment),
            ],
          ),
          AsyncError(:final error) => EavesEmptyState.error(
            message: failureMessageOf(error) ?? 'Não foi possível carregar seus agendamentos.',
            onRetry: () => ref.invalidate(myAppointmentsProvider),
          ),
          _ => const EavesLoading(),
        },
      ],
    );
  }
}
