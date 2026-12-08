import 'package:dio/dio.dart';

import 'package:eaves/features/surveys/data/models/phq_question_model.dart';
import 'package:eaves/features/surveys/domain/entities/phq_response.dart';

/// Endpoints de `/survey`.
class SurveyRemoteDataSource {
  /// Cria o data source.
  const SurveyRemoteDataSource(this._dio);

  final Dio _dio;

  static const String _base = '/survey/phq';

  static List<Map<String, Object?>> _body(List<PhqResponse> responses) => responses
      .map((response) => <String, Object?>{'questionId': response.questionId, 'answerId': response.answerId})
      .toList();

  /// `GET /survey/phq`.
  Future<List<PhqQuestionModel>> getQuestions() async {
    final response = await _dio.get<List<dynamic>>(_base);
    return (response.data ?? const <dynamic>[])
        .map((item) => PhqQuestionModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// `QUERY /survey/phq/phq9/verify` → `{does}`.
  Future<bool> needsPhq9(List<PhqResponse> phq2) async {
    final response = await _dio.request<Map<String, dynamic>>(
      '$_base/phq9/verify',
      data: _body(phq2),
      options: Options(method: 'QUERY'),
    );
    return response.data?['does'] == true;
  }

  /// `POST /survey/phq/daily/answer`.
  Future<void> submitDaily(List<PhqResponse> responses) =>
      _dio.post<void>('$_base/daily/answer', data: _body(responses));

  /// `GET /survey/phq/daily/verify` → `{answered}`.
  Future<bool> isDailyAnswered() async {
    final response = await _dio.get<Map<String, dynamic>>('$_base/daily/verify');
    return response.data?['answered'] == true;
  }
}
