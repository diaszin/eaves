import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';

/// Verifica, a partir do PHQ-2, se o PHQ-9 completo deve ser aplicado.
class VerifyNeedsPhq9UseCase {
  /// Cria o caso de uso.
  const VerifyNeedsPhq9UseCase(this._repository);

  final SurveyRepository _repository;

  /// Quantidade de perguntas do PHQ-2.
  static const int phq2Length = 2;

  /// Executa.
  Future<Result<bool>> call(List<PhqResponse> phq2) async {
    if (phq2.length != phq2Length) {
      return const Result.err(ValidationFailure('O quiz não corresponde ao PHQ-2'));
    }
    return _repository.needsPhq9(phq2);
  }
}
