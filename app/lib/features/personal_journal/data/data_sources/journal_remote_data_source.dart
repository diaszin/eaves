import 'package:dio/dio.dart';

import 'package:eaves/features/personal_journal/data/models/emotion_model.dart';
import 'package:eaves/features/personal_journal/data/models/journal_entry_model.dart';

/// Endpoints de `/personal-journal`.
class JournalRemoteDataSource {
  /// Cria o data source.
  const JournalRemoteDataSource(this._dio);

  final Dio _dio;

  static const String _base = '/personal-journal';

  List<T> _list<T>(List<dynamic>? data, T Function(Map<String, dynamic>) fromJson) =>
      (data ?? const <dynamic>[]).map((item) => fromJson(item as Map<String, dynamic>)).toList();

  /// `GET /personal-journal/emotions`.
  Future<List<EmotionModel>> getEmotions() async =>
      _list((await _dio.get<List<dynamic>>('$_base/emotions')).data, EmotionModel.fromJson);

  /// `GET /personal-journal/`.
  Future<List<JournalEntryModel>> getEntries() async =>
      _list((await _dio.get<List<dynamic>>('$_base/')).data, JournalEntryModel.fromJson);

  /// `GET /personal-journal/journal/:id`.
  Future<JournalEntryModel> getEntry(int id) async {
    final response = await _dio.get<Map<String, dynamic>>('$_base/journal/$id');
    return JournalEntryModel.fromJson(response.data!);
  }

  /// `POST /personal-journal/`.
  Future<void> create({required String content, required int emotionId}) =>
      _dio.post<void>('$_base/', data: <String, Object?>{'content': content, 'emotion': emotionId});
}
