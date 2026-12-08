import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/entities/phq_flow.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/presentation/providers/survey_providers.dart';

/// Estado da tela do PHQ.
@immutable
class PhqState {
  /// Cria o estado.
  const PhqState({required this.flow, this.pendingAnswerId, this.completed = false, this.failure});

  /// Progresso.
  final PhqFlow flow;

  /// Alternativa sendo processada (mostra indicador nela).
  final int? pendingAnswerId;

  /// Se as respostas foram enviadas.
  final bool completed;

  /// Última falha (mostrada uma vez pela tela).
  final Failure? failure;

  /// Se há requisição em andamento.
  bool get busy => pendingAnswerId != null;

  PhqState _copy({PhqFlow? flow, int? pendingAnswerId, bool clearPending = false, bool? completed, Failure? failure}) =>
      PhqState(
        flow: flow ?? this.flow,
        pendingAnswerId: clearPending ? null : pendingAnswerId ?? this.pendingAnswerId,
        completed: completed ?? this.completed,
        failure: failure,
      );
}

/// Conduz o PHQ-2 e, se indicado pela API, o PHQ-9.
class PhqController extends Notifier<PhqState> {
  /// Cria o controller para [questions].
  PhqController(this.questions);

  /// Perguntas carregadas.
  final List<PhqQuestion> questions;

  @override
  PhqState build() => PhqState(flow: PhqFlow(questions: questions));

  /// Volta uma pergunta.
  void previous() {
    if (state.busy) return;
    state = state._copy(flow: state.flow.previous());
  }

  /// Responde a pergunta atual com [answerId].
  Future<void> answer(int answerId) async {
    if (state.busy || state.completed) return;
    final flow = state.flow.answer(answerId);
    state = state._copy(flow: flow, pendingAnswerId: answerId);

    switch (flow.nextAction) {
      case PhqNextAction.advance:
        state = state._copy(flow: flow.next(), clearPending: true);
      case PhqNextAction.submit:
        await _submit(flow);
      case PhqNextAction.verifyPhq2:
        final result = await ref.read(verifyNeedsPhq9UseCaseProvider).call(flow.responses);
        if (!ref.mounted) return;
        switch (result) {
          case Ok(value: true):
            state = state._copy(flow: flow.next(), clearPending: true);
          case Ok(value: false):
            await _submit(flow);
          case Err(:final failure):
            state = state._copy(clearPending: true, failure: failure);
        }
    }
  }

  Future<void> _submit(PhqFlow flow) async {
    final result = await ref.read(submitDailyPhqUseCaseProvider).call(flow.responses);
    if (!ref.mounted) return;
    switch (result) {
      case Ok():
        ref.invalidate(dailyPhqAnsweredProvider);
        state = state._copy(clearPending: true, completed: true);
      case Err(:final failure):
        state = state._copy(clearPending: true, failure: failure);
    }
  }
}

/// Provider do [PhqController], criado com as perguntas carregadas.
final phqControllerProvider = NotifierProvider.autoDispose.family<PhqController, PhqState, List<PhqQuestion>>(
  PhqController.new,
);
