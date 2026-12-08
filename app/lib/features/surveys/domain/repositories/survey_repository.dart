import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';

/// Questionários (PHQ-2 / PHQ-9).
abstract interface class SurveyRepository {
  /// Perguntas do PHQ (as duas primeiras formam o PHQ-2).
  Future<Result<List<PhqQuestion>>> getPhqQuestions();

  /// Se as respostas do PHQ-2 indicam seguir para o PHQ-9.
  Future<Result<bool>> needsPhq9(List<PhqResponse> phq2);

  /// Envia as respostas do dia.
  Future<Result<void>> submitDaily(List<PhqResponse> responses);

  /// Se o questionário de hoje já foi respondido.
  Future<Result<bool>> isDailyAnswered();
}
