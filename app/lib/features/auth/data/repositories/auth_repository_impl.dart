import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/network/dio_error_mapper.dart';
import 'package:eaves/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:eaves/features/auth/data/models/sign_up_request_model.dart';
import 'package:eaves/features/auth/data/models/update_profile_request_model.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_authorization.dart';
import 'package:eaves/features/auth/domain/entities/profile_update.dart';
import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';
import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Implementação de [AuthRepository] sobre a API.
class AuthRepositoryImpl implements AuthRepository {
  /// Cria o repositório.
  const AuthRepositoryImpl(this._remote);

  final AuthRemoteDataSource _remote;

  @override
  Future<Result<AuthToken>> signIn({required String email, required String password}) =>
      guardRequest(() async => (await _remote.signIn(email: email, password: password)).toEntity());

  @override
  Future<Result<AuthToken>> signInWithMicrosoft(MicrosoftAuthorization authorization) => guardRequest(
    () async => (await _remote.signInWithMicrosoft(
      code: authorization.code,
      codeVerifier: authorization.codeVerifier,
      redirectUri: authorization.redirectUri,
    )).toEntity(),
  );

  @override
  Future<Result<void>> signUp(SignUpData data) =>
      guardRequest(() => _remote.signUp(SignUpRequestModel.fromEntity(data)));

  @override
  Future<Result<UserProfile>> getProfile() => guardRequest(() async => (await _remote.getProfile()).toEntity());

  @override
  Future<Result<void>> updateProfile(ProfileUpdate update) =>
      guardRequest(() => _remote.updateProfile(UpdateProfileRequestModel.fromEntity(update)));

  @override
  Future<Result<void>> changePassword({required String oldPassword, required String newPassword}) =>
      guardRequest(() => _remote.changePassword(oldPassword: oldPassword, newPassword: newPassword));

  @override
  Future<Result<void>> forgotPassword(String email) => guardRequest(() => _remote.forgotPassword(email));

  @override
  Future<Result<void>> resetPassword({required String token, required String password}) =>
      guardRequest(() => _remote.resetPassword(token: token, password: password));
}
