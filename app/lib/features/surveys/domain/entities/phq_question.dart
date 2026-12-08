import 'package:freezed_annotation/freezed_annotation.dart';

part 'phq_question.freezed.dart';

/// Pergunta do PHQ com as alternativas.
@freezed
abstract class PhqQuestion with _$PhqQuestion {
  /// Cria a pergunta.
  const factory PhqQuestion({required int id, required String title, required List<PhqAnswer> answers}) = _PhqQuestion;
}

/// Alternativa de resposta.
@freezed
abstract class PhqAnswer with _$PhqAnswer {
  /// Cria a alternativa.
  const factory PhqAnswer({required int id, required String content, required int score}) = _PhqAnswer;
}
