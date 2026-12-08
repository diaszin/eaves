import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';

/// Entradas do diário, da mais recente para a mais antiga.
class GetJournalEntriesUseCase {
  /// Cria o caso de uso.
  const GetJournalEntriesUseCase(this._repository);

  final JournalRepository _repository;

  /// Executa.
  Future<Result<List<JournalEntry>>> call() async => (await _repository.getEntries()).map(
    (entries) => <JournalEntry>[...entries]..sort((a, b) => b.createdAt.compareTo(a.createdAt)),
  );
}
