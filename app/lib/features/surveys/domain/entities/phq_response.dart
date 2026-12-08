import 'package:freezed_annotation/freezed_annotation.dart';

part 'phq_response.freezed.dart';

/// Resposta escolhida para uma pergunta.
@freezed
abstract class PhqResponse with _$PhqResponse {
  /// Cria a resposta.
  const factory PhqResponse({required int questionId, required int answerId}) = _PhqResponse;
}
