import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';

part 'journal_entry.freezed.dart';

/// Entrada do diário pessoal. [content] só vem na consulta individual.
@freezed
abstract class JournalEntry with _$JournalEntry {
  /// Cria a entrada.
  const factory JournalEntry({
    required int id,
    required Emotion emotion,
    required DateTime createdAt,
    String? content,
  }) = _JournalEntry;
}
