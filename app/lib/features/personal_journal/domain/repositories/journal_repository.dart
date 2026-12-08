import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';

/// Diário pessoal.
abstract interface class JournalRepository {
  /// Emoções disponíveis.
  Future<Result<List<Emotion>>> getEmotions();

  /// Entradas do usuário (sem conteúdo).
  Future<Result<List<JournalEntry>>> getEntries();

  /// Entrada completa.
  Future<Result<JournalEntry>> getEntry(int id);

  /// Registra uma entrada.
  Future<Result<void>> create({required String content, required int emotionId});
}
