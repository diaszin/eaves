import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';

/// Perguntas do PHQ.
class GetPhqQuestionsUseCase {
  /// Cria o caso de uso.
  const GetPhqQuestionsUseCase(this._repository);

  final SurveyRepository _repository;

  /// Executa; falha se não houver perguntas.
  Future<Result<List<PhqQuestion>>> call() async {
    final result = await _repository.getPhqQuestions();
    if (result case Ok(:final value) when value.isEmpty) {
      return const Result.err(
        NotFoundFailure(message: 'Não foi possível obter as suas perguntas diárias! Tente novamente mais tarde'),
      );
    }
    return result;
  }
}
