import 'package:eaves/core/error/failure.dart';
import 'package:eaves/features/surveys/domain/entities/phq_flow.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';
import 'package:eaves/features/surveys/domain/use_cases/verify_needs_phq9_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements SurveyRepository {}

List<PhqQuestion> _questions(int count) => <PhqQuestion>[
  for (var i = 1; i <= count; i++)
    PhqQuestion(
      id: i,
      title: 'Pergunta $i',
      answers: <PhqAnswer>[PhqAnswer(id: i * 10, content: 'Nunca', score: 0)],
    ),
];

void main() {
  group('PhqFlow', () {
    test('1ª pergunta avança; 2ª pede verificação; última envia', () {
      var flow = PhqFlow(questions: _questions(4));
      flow = flow.answer(10);
      expect(flow.nextAction, PhqNextAction.advance);
      flow = flow.next().answer(20);
      expect(flow.nextAction, PhqNextAction.verifyPhq2);
      expect(flow.responses, const <PhqResponse>[
        PhqResponse(questionId: 1, answerId: 10),
        PhqResponse(questionId: 2, answerId: 20),
      ]);
      flow = flow.next().next().answer(40);
      expect(flow.isLast, isTrue);
      expect(flow.nextAction, PhqNextAction.submit);
    });

    test('voltar e responder de novo substitui a resposta', () {
      final flow = PhqFlow(questions: _questions(3)).answer(10).next().previous().answer(11);
      expect(flow.responses, const <PhqResponse>[PhqResponse(questionId: 1, answerId: 11)]);
    });

    test('não sai dos limites', () {
      final flow = PhqFlow(questions: _questions(2));
      expect(flow.previous().step, 0);
      expect(flow.next().next().next().step, 1);
    });
  });

  test('VerifyNeedsPhq9UseCase exige exatamente 2 respostas', () async {
    final repository = _MockRepository();
    final result = await VerifyNeedsPhq9UseCase(repository)(const <PhqResponse>[
      PhqResponse(questionId: 1, answerId: 1),
    ]);
    expect(result.failureOrNull, isA<ValidationFailure>());
    verifyZeroInteractions(repository);
  });
}
