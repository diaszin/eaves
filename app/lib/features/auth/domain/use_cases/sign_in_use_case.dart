import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';

/// Login com e-mail e senha, salvando a sessão.
class SignInUseCase {
  /// Cria o caso de uso.
  const SignInUseCase(this._auth, this._session);

  final AuthRepository _auth;
  final SessionRepository _session;

  /// Executa.
  Future<Result<AuthSession>> call({required String email, required String password}) async =>
      (await _auth.signIn(email: email.trim(), password: password)).andThen(_session.save);
}
