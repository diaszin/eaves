import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/network/dio_error_mapper.dart';
import 'package:eaves/features/surveys/data/data_sources/survey_remote_data_source.dart';
import 'package:eaves/features/surveys/domain/entities/phq_question.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';
import 'package:eaves/features/surveys/domain/repositories/survey_repository.dart';

/// Implementação de [SurveyRepository] sobre a API.
class SurveyRepositoryImpl implements SurveyRepository {
  /// Cria o repositório.
  const SurveyRepositoryImpl(this._remote);

  final SurveyRemoteDataSource _remote;

  @override
  Future<Result<List<PhqQuestion>>> getPhqQuestions() =>
      guardRequest(() async => (await _remote.getQuestions()).map((model) => model.toEntity()).toList());

  @override
  Future<Result<bool>> needsPhq9(List<PhqResponse> phq2) => guardRequest(() => _remote.needsPhq9(phq2));

  @override
  Future<Result<void>> submitDaily(List<PhqResponse> responses) => guardRequest(() => _remote.submitDaily(responses));

  @override
  Future<Result<bool>> isDailyAnswered() => guardRequest(_remote.isDailyAnswered);
}
