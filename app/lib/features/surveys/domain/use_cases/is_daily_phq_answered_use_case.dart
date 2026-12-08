import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';

/// Se o questionário de hoje já foi respondido.
class IsDailyPhqAnsweredUseCase {
  /// Cria o caso de uso.
  const IsDailyPhqAnsweredUseCase(this._repository);

  final SurveyRepository _repository;

  /// Executa.
  Future<Result<bool>> call() => _repository.isDailyAnswered();
}
