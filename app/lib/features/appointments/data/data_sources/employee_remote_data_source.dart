import 'package:dio/dio.dart';

import 'package:eaves/features/appointments/data/models/professional_model.dart';

/// Endpoints de `/employees`.
class EmployeeRemoteDataSource {
  /// Cria o data source.
  const EmployeeRemoteDataSource(this._dio);

  final Dio _dio;

  /// `GET /employees?role=trainee`.
  Future<List<ProfessionalModel>> getTrainees() async {
    final response = await _dio.get<List<dynamic>>('/employees', queryParameters: <String, Object?>{'role': 'trainee'});
    return (response.data ?? const <dynamic>[])
        .map((item) => ProfessionalModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
