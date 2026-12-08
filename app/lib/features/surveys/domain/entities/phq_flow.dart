import 'package:meta/meta.dart';

import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';

/// Próxima ação depois de responder uma pergunta.
enum PhqNextAction {
  /// Avança para a próxima pergunta.
  advance,

  /// Consulta a API para decidir entre enviar ou seguir para o PHQ-9.
  verifyPhq2,

  /// Envia as respostas.
  submit,
}

/// Progresso no questionário (imutável). Regras do fluxo do app RN: depois
/// da 2ª pergunta (PHQ-2) a API decide se continua; na última, envia.
@immutable
class PhqFlow {
  /// Cria o progresso.
  const PhqFlow({required this.questions, this.step = 0, this.responses = const <PhqResponse>[]});

  /// Perguntas.
  final List<PhqQuestion> questions;

  /// Índice da pergunta atual.
  final int step;

  /// Respostas até agora (índice = passo).
  final List<PhqResponse> responses;

  /// Pergunta atual.
  PhqQuestion get current => questions[step];

  /// Se está na primeira pergunta.
  bool get isFirst => step == 0;

  /// Se está na última pergunta.
  bool get isLast => step == questions.length - 1;

  /// Registra [answerId] para a pergunta atual (descarta respostas à frente).
  PhqFlow answer(int answerId) => PhqFlow(
    questions: questions,
    step: step,
    responses: <PhqResponse>[
      ...responses.take(step),
      PhqResponse(questionId: current.id, answerId: answerId),
    ],
  );

  /// O que fazer depois de responder a pergunta atual.
  PhqNextAction get nextAction {
    if (step == 1) return PhqNextAction.verifyPhq2;
    if (isLast) return PhqNextAction.submit;
    return PhqNextAction.advance;
  }

  /// Avança uma pergunta (sem passar da última).
  PhqFlow next() => isLast ? this : PhqFlow(questions: questions, step: step + 1, responses: responses);

  /// Volta uma pergunta (sem passar da primeira).
  PhqFlow previous() => isFirst ? this : PhqFlow(questions: questions, step: step - 1, responses: responses);
}
