import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/use_cases/verify_needs_phq9_use_case.dart';
import 'package:eaves/features/surveys/presentation/providers/phq_controller.dart';
import 'package:eaves/features/surveys/presentation/providers/survey_providers.dart';
import 'package:eaves/features/surveys/presentation/widgets/answer_button.dart';

/// Questionário diário "Como está você hoje?".
class PhqScreen extends ConsumerWidget {
  /// Cria a tela.
  const PhqScreen({super.key});

  static const String _title = 'Como está você hoje?';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions = ref.watch(phqQuestionsProvider);
    return switch (questions) {
      AsyncData(:final value) => _PhqQuestionnaire(questions: value),
      AsyncError(:final error) => EavesScaffold(
        title: _title,
        body: EavesEmptyState.error(
          message: failureMessageOf(error) ?? 'Não foi possível obter as suas perguntas diárias.',
          onRetry: () => ref.invalidate(phqQuestionsProvider),
        ),
      ),
      _ => const EavesScaffold(title: _title, body: EavesLoading()),
    };
  }
}

class _PhqQuestionnaire extends ConsumerWidget {
  const _PhqQuestionnaire({required this.questions});

  final List<PhqQuestion> questions;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = phqControllerProvider(questions);
    ref.listen(provider, (previous, next) async {
      if (next.completed && !(previous?.completed ?? false)) {
        await EavesBottomSheet.showSuccess(context, message: 'Obrigado pela sua resposta');
        if (context.mounted) context.go(AppRoutes.home);
      } else if (next.failure != null && previous?.failure != next.failure) {
        await EavesBottomSheet.showError(context, message: next.failure!.message);
      }
    });
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final flow = state.flow;

    void back() => flow.isFirst ? context.pop() : controller.previous();

    return PopScope(
      canPop: flow.isFirst && !state.busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !state.busy) controller.previous();
      },
      child: EavesScaffold(
        title: PhqScreen._title,
        scrollable: true,
        leading: EavesIconButton(
          icon: Icons.chevron_left,
          semanticLabel: flow.isFirst ? 'Fechar' : 'Pergunta anterior',
          variant: EavesIconButtonVariant.plain,
          loading: state.busy,
          onPressed: state.busy ? null : back,
        ),
        body: AnimatedSwitcher(
          duration: context.eavesReduceMotion ? Duration.zero : EavesMotion.state,
          child: Column(
            key: ValueKey<int>(flow.step),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: EavesSpacing.lg,
            children: <Widget>[
              // Até a API decidir pelo PHQ-9, o questionário tem só as 2 perguntas do PHQ-2.
              EavesStepper(
                current: flow.step + 1,
                total: flow.step < VerifyNeedsPhq9UseCase.phq2Length
                    ? VerifyNeedsPhq9UseCase.phq2Length
                    : questions.length,
              ),
              EavesText(
                flow.current.title,
                variant: EavesTextVariant.titleSmall,
                tone: EavesTextTone.brand,
                align: TextAlign.center,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: EavesSpacing.sm,
                children: <Widget>[
                  for (final answer in flow.current.answers)
                    AnswerButton(
                      label: answer.content,
                      loading: state.pendingAnswerId == answer.id,
                      onPressed: state.busy ? null : () => controller.answer(answer.id),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
