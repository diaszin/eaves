import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_authorization.dart';
import 'package:eaves/features/auth/domain/entities/profile_update.dart';
import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';
import 'package:eaves/features/auth/domain/entities/user_profile.dart';

/// Operações de conta na API (`/auth`).
abstract interface class AuthRepository {
  /// Login com e-mail e senha.
  Future<Result<AuthToken>> signIn({required String email, required String password});

  /// Troca o código Microsoft por um token Eaves.
  ///
  /// Retorna `NotFoundFailure` com `details['email']` se a conta não existe.
  Future<Result<AuthToken>> signInWithMicrosoft(MicrosoftAuthorization authorization);

  /// Cadastro.
  Future<Result<void>> signUp(SignUpData data);

  /// Perfil do usuário autenticado.
  Future<Result<UserProfile>> getProfile();

  /// Altera o perfil.
  Future<Result<void>> updateProfile(ProfileUpdate update);

  /// Troca de senha.
  Future<Result<void>> changePassword({required String oldPassword, required String newPassword});

  /// Solicita o link de redefinição de senha.
  Future<Result<void>> forgotPassword(String email);

  /// Redefine a senha com o token do link.
  Future<Result<void>> resetPassword({required String token, required String password});
}
