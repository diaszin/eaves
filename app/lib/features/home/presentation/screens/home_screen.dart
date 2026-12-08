import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/appointments/presentation/providers/appointment_providers.dart';
import 'package:eaves/features/auth/presentation/providers/session_controller.dart';
import 'package:eaves/features/home/presentation/widgets/daily_survey_card.dart';
import 'package:eaves/features/home/presentation/widgets/greeting_header.dart';
import 'package:eaves/features/home/presentation/widgets/recent_appointments_section.dart';
import 'package:eaves/features/surveys/presentation/providers/survey_providers.dart';

/// Aba "Início".
class HomeScreen extends ConsumerWidget {
  /// Cria a tela.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstName = ref.watch(authUserProvider)?.firstName ?? '';
    return EavesScaffold(
      title: 'Início',
      padded: false,
      scrollable: false,
      actions: <Widget>[
        EavesIconButton(
          icon: Icons.person,
          semanticLabel: 'Perfil',
          onPressed: () => context.push(AppRoutes.profileMenu),
        ),
      ],
      body: EavesRefresh(
        onRefresh: () async {
          ref
            ..invalidate(dailyPhqAnsweredProvider)
            ..invalidate(myAppointmentsProvider);
          try {
            await ref.read(myAppointmentsProvider.future);
          } on Object {
            // O erro aparece na própria seção.
          }
        },
        child: ListView(
          padding: const EdgeInsets.all(EavesSpacing.lg),
          children: <Widget>[
            GreetingHeader(firstName: firstName),
            const EavesGap.xl(),
            const DailySurveyCard(),
            const EavesGap.xl(),
            const RecentAppointmentsSection(),
          ],
        ),
      ),
    );
  }
}
