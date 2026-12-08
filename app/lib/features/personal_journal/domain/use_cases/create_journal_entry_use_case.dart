import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';

/// Registra um desabafo.
class CreateJournalEntryUseCase {
  /// Cria o caso de uso.
  const CreateJournalEntryUseCase(this._repository);

  final JournalRepository _repository;

  /// Executa; exige emoção e conteúdo não vazio.
  Future<Result<void>> call({required String content, required int? emotionId}) async {
    if (emotionId == null) return const Result.err(ValidationFailure('Uma emoção deve ser escolhida'));
    if (content.trim().isEmpty) return const Result.err(ValidationFailure('Esse campo é obrigatório'));
    return _repository.create(content: content, emotionId: emotionId);
  }
}
