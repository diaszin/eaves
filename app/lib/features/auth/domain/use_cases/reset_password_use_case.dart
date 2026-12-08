import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Redefine a senha com o token recebido por e-mail.
class ResetPasswordUseCase {
  /// Cria o caso de uso.
  const ResetPasswordUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<void>> call({required String token, required String password}) =>
      _auth.resetPassword(token: token, password: password);
}
