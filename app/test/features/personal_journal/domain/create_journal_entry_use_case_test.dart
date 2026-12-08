import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';
import 'package:eaves/features/personal_journal/domain/use_cases/create_journal_entry_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements JournalRepository {}

void main() {
  late _MockRepository repository;
  late CreateJournalEntryUseCase useCase;

  setUp(() {
    repository = _MockRepository();
    useCase = CreateJournalEntryUseCase(repository);
  });

  test('exige emoção', () async {
    final result = await useCase(content: 'Hoje foi difícil', emotionId: null);
    expect(result.failureOrNull?.message, 'Uma emoção deve ser escolhida');
  });

  test('exige conteúdo', () async {
    final result = await useCase(content: '   ', emotionId: 1);
    expect(result.failureOrNull, isA<ValidationFailure>());
    verifyZeroInteractions(repository);
  });

  test('envia conteúdo e emoção', () async {
    when(() => repository.create(content: 'Hoje foi difícil', emotionId: 2))
        .thenAnswer((_) async => const Result.ok(null));
    expect((await useCase(content: 'Hoje foi difícil', emotionId: 2)).isOk, isTrue);
  });
}
