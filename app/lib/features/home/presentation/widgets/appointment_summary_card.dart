import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/utils/date_formats.dart';
import 'package:eaves/features/appointments/domain/entities/appointment.dart';
import 'package:eaves/features/appointments/domain/value_objects/appointment_status.dart';
import 'package:eaves/features/appointments/presentation/providers/cancel_appointment_controller.dart';

/// Consulta na home, com cancelamento em linha e confirmação.
class AppointmentSummaryCard extends ConsumerStatefulWidget {
  /// Cria o card.
  const AppointmentSummaryCard({required this.appointment, super.key});

  /// Consulta.
  final Appointment appointment;

  @override
  ConsumerState<AppointmentSummaryCard> createState() => _AppointmentSummaryCardState();
}

class _AppointmentSummaryCardState extends ConsumerState<AppointmentSummaryCard> {
  bool _confirming = false;

  @override
  Widget build(BuildContext context) {
    final appointment = widget.appointment;
    final provider = cancelAppointmentControllerProvider(appointment.id);
    final cancel = ref.watch(provider);
    final now = ref.watch(clockProvider)();

    final isCancelled = appointment.status == AppointmentStatus.cancelled;
    final canCancel = appointment.canCancelAt(now);
    final day = DateFormats.isSameDay(appointment.initialDate, now)
        ? 'Hoje'
        : DateFormats.weekdayDayMonth(appointment.initialDate);
    final when = '$day • ${DateFormats.time(appointment.initialDate)} às ${DateFormats.time(appointment.endDate)}';
    final name = appointment.professionalName.isEmpty ? 'Profissional' : appointment.professionalName;

    return EavesCard(
      padding: EavesCardPadding.sm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: EavesSpacing.sm,
        children: <Widget>[
          Row(
            spacing: EavesSpacing.sm,
            children: <Widget>[
              const EavesAvatar.icon(icon: Icons.nature_people),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: EavesSpacing.xs,
                  children: <Widget>[
                    EavesText(
                      name,
                      tone: isCancelled ? EavesTextTone.disabled : EavesTextTone.ink,
                      strikethrough: isCancelled,
                      maxLines: 1,
                    ),
                    EavesChip.tag(label: when),
                  ],
                ),
              ),
              EavesChip.tag(
                label: isCancelled ? 'Cancelado' : 'Agendado',
                tone: isCancelled ? EavesChipTone.danger : EavesChipTone.success,
              ),
            ],
          ),
          if (canCancel && !_confirming)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: EavesButton(
                label: 'Cancelar',
                variant: EavesButtonVariant.dangerOutline,
                size: EavesButtonSize.sm,
                onPressed: () => setState(() => _confirming = true),
              ),
            ),
          if (canCancel && _confirming)
            EavesCard(
              variant: EavesCardVariant.plain,
              padding: EavesCardPadding.sm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: EavesSpacing.sm,
                children: <Widget>[
                  const EavesText(
                    'Tem certeza que deseja cancelar este agendamento? Essa ação não pode ser desfeita.',
                    variant: EavesTextVariant.bodySmall,
                    tone: EavesTextTone.danger,
                  ),
                  Wrap(
                    spacing: EavesSpacing.sm,
                    runSpacing: EavesSpacing.sm,
                    children: <Widget>[
                      EavesButton(
                        label: cancel.isLoading ? 'Cancelando...' : 'Confirmar cancelamento',
                        variant: EavesButtonVariant.danger,
                        size: EavesButtonSize.sm,
                        onPressed: cancel.isLoading ? null : () => ref.read(provider.notifier).cancel(),
                      ),
                      EavesButton(
                        label: 'Voltar',
                        variant: EavesButtonVariant.neutral,
                        size: EavesButtonSize.sm,
                        onPressed: cancel.isLoading
                            ? null
                            : () {
                                ref.read(provider.notifier).reset();
                                setState(() => _confirming = false);
                              },
                      ),
                    ],
                  ),
                  if (cancel.hasError)
                    EavesText(
                      failureMessageOf(cancel.error) ?? 'Não foi possível cancelar o agendamento. Tente novamente.',
                      variant: EavesTextVariant.bodySmall,
                      tone: EavesTextTone.danger,
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
