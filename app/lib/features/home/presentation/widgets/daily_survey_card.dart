import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/surveys/presentation/providers/survey_providers.dart';

/// Convite para o questionário diário ("Como você está hoje?").
class DailySurveyCard extends ConsumerWidget {
  /// Cria o card.
  const DailySurveyCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final answered = ref.watch(dailyPhqAnsweredProvider);
    final isAnswered = answered.value ?? false;

    return EavesCard(
      variant: EavesCardVariant.highlighted,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: EavesSpacing.md,
        children: <Widget>[
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: EavesChip.tag(label: '1 min', icon: Icons.timelapse, tone: EavesChipTone.neutral),
          ),
          const EavesText('Como você está hoje?', variant: EavesTextVariant.titleSmall, tone: EavesTextTone.inkStrong),
          const EavesText.caption('Uma breve reflexão sobre como você está se sentindo hoje.'),
          if (isAnswered)
            const EavesButton(
              label: 'Já respondido',
              variant: EavesButtonVariant.success,
              trailingIcon: Icons.check,
              onPressed: null,
            )
          else
            EavesButton(
              label: 'Responder',
              trailingIcon: Icons.chevron_right,
              loading: answered.isLoading,
              onPressed: () => context.push(AppRoutes.phq),
            ),
        ],
      ),
    );
  }
}
