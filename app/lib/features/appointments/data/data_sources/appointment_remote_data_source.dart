import 'package:dio/dio.dart';

import 'package:eaves/features/appointments/data/models/appointment_model.dart';
import 'package:eaves/features/appointments/data/models/available_slot_model.dart';

/// Endpoints de `/appointments` e `/schedules`.
class AppointmentRemoteDataSource {
  /// Cria o data source.
  const AppointmentRemoteDataSource(this._dio);

  final Dio _dio;

  /// `GET /schedules/user/:id/slots?date=ISO`.
  Future<List<AvailableSlotModel>> getSlots({required int professionalId, required DateTime day}) async {
    final response = await _dio.get<List<dynamic>>(
      '/schedules/user/$professionalId/slots',
      queryParameters: <String, Object?>{'date': day.toUtc().toIso8601String()},
    );
    return (response.data ?? const <dynamic>[])
        .map((item) => AvailableSlotModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// `POST /appointments/`.
  Future<void> create({required int professionalId, required DateTime start}) => _dio.post<void>(
    '/appointments/',
    data: <String, Object?>{'initialDate': start.toUtc().toIso8601String(), 'professionalId': professionalId},
  );

  /// `GET /appointments/`.
  Future<List<AppointmentModel>> getMine() async {
    final response = await _dio.get<List<dynamic>>('/appointments/');
    return (response.data ?? const <dynamic>[])
        .map((item) => AppointmentModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  /// `PATCH /appointments/:id/cancel`.
  Future<void> cancel(int id) => _dio.patch<void>('/appointments/$id/cancel');
}
