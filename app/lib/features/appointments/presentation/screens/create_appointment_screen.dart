import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/core/utils/date_formats.dart';
import 'package:eaves/features/appointments/domain/entities/available_slot.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';
import 'package:eaves/features/appointments/presentation/providers/create_appointment_controller.dart';
import 'package:eaves/features/appointments/presentation/widgets/professional_card.dart';

/// Agendamento com um profissional: escolha de dia e horário.
class CreateAppointmentScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const CreateAppointmentScreen({required this.professional, super.key});

  /// Profissional escolhido.
  final Professional professional;

  @override
  ConsumerState<CreateAppointmentScreen> createState() => _CreateAppointmentScreenState();
}

class _CreateAppointmentScreenState extends ConsumerState<CreateAppointmentScreen> {
  late final DateTime _today;
  late DateTime _day;
  AvailableSlot? _slot;
  bool _showSlotError = false;

  @override
  void initState() {
    super.initState();
    final now = ref.read(clockProvider)();
    _today = DateTime(now.year, now.month, now.day);
    _day = _today;
  }

  SlotQuery get _query => (professionalId: widget.professional.id, day: _day);

  void _selectDay(DateTime day) => setState(() {
    _day = day;
    _slot = null;
    _showSlotError = false;
  });

  void _toggleSlot(AvailableSlot slot) => setState(() {
    _slot = _slot == slot ? null : slot;
    _showSlotError = _slot == null;
  });

  void _submit() {
    if (_slot == null) {
      setState(() => _showSlotError = true);
      return;
    }
    ref
        .read(createAppointmentControllerProvider.notifier)
        .submit(professionalId: widget.professional.id, day: _day, slot: _slot);
  }

  @override
  Widget build(BuildContext context) {
    listenAction<void>(
      ref,
      createAppointmentControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Agendamento confirmado');
        if (!context.mounted) return;
        if (context.canPop()) {
          context.pop();
        } else {
          context.go(AppRoutes.appointments);
        }
      },
    );
    final submitting = ref.watch(createAppointmentControllerProvider).isLoading;
    final slots = ref.watch(availableSlotsProvider(_query));

    return EavesScaffold(
      title: 'Agendar consulta',
      scrollable: true,
      bottom: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: EavesSpacing.md,
        children: <Widget>[
          if (_slot != null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: EavesSpacing.xs,
              children: <Widget>[
                const EavesText('Sessão selecionada', variant: EavesTextVariant.bodySmall),
                EavesText(
                  '${DateFormats.weekdayDayMonth(_day)} • ${_slot!.startTime}',
                  variant: EavesTextVariant.bodyStrong,
                  tone: EavesTextTone.inkStrong,
                ),
              ],
            ),
          EavesButton(
            label: 'Confirmar agendamento',
            size: EavesButtonSize.lg,
            loading: submitting,
            onPressed: _slot == null || slots.isLoading ? null : _submit,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ProfessionalCard(professional: widget.professional),
          const EavesGap.lg(),
          const EavesText('Escolha uma data', variant: EavesTextVariant.titleSmall),
          const EavesGap.md(),
          EavesDateStrip(
            firstDay: _today,
            selected: _day,
            loadingDay: slots.isLoading ? _day : null,
            onSelected: _selectDay,
          ),
          const EavesGap.lg(),
          switch (slots) {
            AsyncData(:final value) when value.isEmpty => const EavesEmptyState(
              message: 'Nenhum horário livre neste dia. Tente outra data.',
              icon: Icons.event_busy_outlined,
            ),
            AsyncData(:final value) => EavesGrid(
              children: <Widget>[
                for (final slot in value)
                  EavesSlotTile(
                    title: '${slot.startTime} a ${slot.endTime}',
                    selected: slot == _slot,
                    onPressed: () => _toggleSlot(slot),
                  ),
              ],
            ),
            AsyncError(:final error) => EavesEmptyState.error(
              message: failureMessageOf(error) ?? 'Não foi possível carregar os horários.',
              onRetry: () => ref.invalidate(availableSlotsProvider(_query)),
            ),
            _ => const EavesLoading(),
          },
          if (_showSlotError) ...<Widget>[
            const EavesGap.sm(),
            const EavesText(
              'Escolha um horário para continuar',
              variant: EavesTextVariant.bodySmall,
              tone: EavesTextTone.error,
            ),
          ],
        ],
      ),
    );
  }
}
