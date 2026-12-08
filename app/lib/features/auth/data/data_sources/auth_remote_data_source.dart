import 'package:dio/dio.dart';

import 'package:eaves/features/auth/data/models/profile_model.dart';
import 'package:eaves/features/auth/data/models/sign_in_response_model.dart';
import 'package:eaves/features/auth/data/models/sign_up_request_model.dart';
import 'package:eaves/features/auth/data/models/update_profile_request_model.dart';

/// Endpoints de `/auth`.
class AuthRemoteDataSource {
  /// Cria o data source.
  const AuthRemoteDataSource(this._dio);

  final Dio _dio;

  static const String _base = '/auth';

  /// `POST /auth/login`.
  Future<SignInResponseModel> signIn({required String email, required String password}) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '$_base/login',
      data: <String, Object?>{'email': email, 'password': password},
    );
    return SignInResponseModel.fromJson(response.data!);
  }

  /// `POST /auth/microsoft`.
  Future<SignInResponseModel> signInWithMicrosoft({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '$_base/microsoft',
      data: <String, Object?>{'code': code, 'codeVerifier': codeVerifier, 'redirectUri': redirectUri},
    );
    return SignInResponseModel.fromJson(response.data!);
  }

  /// `POST /auth/signup`.
  Future<void> signUp(SignUpRequestModel body) => _dio.post<void>('$_base/signup', data: body.toJson());

  /// `GET /auth/profile`.
  Future<ProfileModel> getProfile() async {
    final response = await _dio.get<Map<String, dynamic>>('$_base/profile');
    return ProfileModel.fromJson(response.data!);
  }

  /// `PATCH /auth/profile`.
  Future<void> updateProfile(UpdateProfileRequestModel body) => _dio.patch<void>('$_base/profile', data: body.toJson());

  /// `PUT /auth/profile/change-password`.
  Future<void> changePassword({required String oldPassword, required String newPassword}) => _dio.put<void>(
    '$_base/profile/change-password',
    data: <String, Object?>{'oldPassword': oldPassword, 'newPassword': newPassword},
  );

  /// `POST /auth/password/forgot`.
  Future<void> forgotPassword(String email) =>
      _dio.post<void>('$_base/password/forgot', data: <String, Object?>{'email': email});

  /// `POST /auth/password/reset`.
  Future<void> resetPassword({required String token, required String password}) =>
      _dio.post<void>('$_base/password/reset', data: <String, Object?>{'token': token, 'password': password});
}
