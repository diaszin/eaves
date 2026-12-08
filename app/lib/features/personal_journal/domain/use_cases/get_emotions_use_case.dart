import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';

/// Lista as emoções.
class GetEmotionsUseCase {
  /// Cria o caso de uso.
  const GetEmotionsUseCase(this._repository);

  final JournalRepository _repository;

  /// Executa.
  Future<Result<List<Emotion>>> call() => _repository.getEmotions();
}
