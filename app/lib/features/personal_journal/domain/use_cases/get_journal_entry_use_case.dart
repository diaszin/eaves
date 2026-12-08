import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';
import 'package:eaves/features/personal_journal/domain/repositories/journal_repository.dart';

/// Uma entrada completa do diário.
class GetJournalEntryUseCase {
  /// Cria o caso de uso.
  const GetJournalEntryUseCase(this._repository);

  final JournalRepository _repository;

  /// Executa.
  Future<Result<JournalEntry>> call(int id) => _repository.getEntry(id);
}
