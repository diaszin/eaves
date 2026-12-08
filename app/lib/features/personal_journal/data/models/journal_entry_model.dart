import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/personal_journal/data/models/emotion_model.dart';
import 'package:eaves/features/personal_journal/domain/entities/journal_entry.dart';

part 'journal_entry_model.g.dart';

/// Entrada de `GET /personal-journal` e `GET /personal-journal/journal/:id`.
@JsonSerializable(createToJson: false)
class JournalEntryModel {
  /// Cria o modelo.
  const JournalEntryModel({required this.id, required this.emotion, required this.createdDate, this.content});

  /// Converte do JSON.
  factory JournalEntryModel.fromJson(Map<String, dynamic> json) => _$JournalEntryModelFromJson(json);

  /// Id.
  final int id;

  /// Emoção.
  final EmotionModel emotion;

  /// Data de criação (ISO 8601).
  final DateTime createdDate;

  /// Conteúdo (só na consulta individual).
  final String? content;

  /// Converte para entidade.
  JournalEntry toEntity() =>
      JournalEntry(id: id, emotion: emotion.toEntity(), createdAt: createdDate, content: content);
}
