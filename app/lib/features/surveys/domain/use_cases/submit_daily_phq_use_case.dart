import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';

/// Envia as respostas do questionário diário.
class SubmitDailyPhqUseCase {
  /// Cria o caso de uso.
  const SubmitDailyPhqUseCase(this._repository);

  final SurveyRepository _repository;

  /// Executa.
  Future<Result<void>> call(List<PhqResponse> responses) => _repository.submitDaily(responses);
}
