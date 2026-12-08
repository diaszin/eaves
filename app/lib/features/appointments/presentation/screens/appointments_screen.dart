import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/appointments/domain/entities/professional.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';
import 'package:eaves/features/appointments/presentation/widgets/professional_card.dart';

/// Aba "Procurar consultas": lista de profissionais.
class AppointmentsScreen extends ConsumerWidget {
  /// Cria a tela.
  const AppointmentsScreen({super.key});

  void _open(BuildContext context, Professional professional) {
    context.push(
      Uri(
        path: AppRoutes.appointmentsCreate,
        queryParameters: <String, String>{'id': '${professional.id}', 'fullname': professional.fullName},
      ).toString(),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final professionals = ref.watch(professionalsProvider);
    return EavesScaffold(
      title: 'Procurar consultas',
      padded: false,
      scrollable: false,
      body: switch (professionals) {
        AsyncData(:final value) when value.isEmpty => const EavesEmptyState(
          message: 'Nenhum profissional disponível no momento.',
          icon: Icons.healing_outlined,
        ),
        AsyncData(:final value) => EavesRefresh(
          onRefresh: () => ref.refresh(professionalsProvider.future),
          child: ListView.separated(
            padding: const EdgeInsets.all(EavesSpacing.lg),
            itemCount: value.length,
            separatorBuilder: (_, _) => const EavesGap.lg(),
            itemBuilder: (context, index) =>
                ProfessionalCard(professional: value[index], onPressed: () => _open(context, value[index])),
          ),
        ),
        AsyncError(:final error) => EavesEmptyState.error(
          message: failureMessageOf(error) ?? 'Não foi possível carregar os profissionais.',
          onRetry: () => ref.invalidate(professionalsProvider),
        ),
        _ => const EavesLoading(),
      },
    );
  }
}
