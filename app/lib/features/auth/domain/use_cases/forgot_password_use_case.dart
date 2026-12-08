import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Solicita o link de redefinição de senha.
class ForgotPasswordUseCase {
  /// Cria o caso de uso.
  const ForgotPasswordUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<void>> call(String email) => _auth.forgotPassword(email.trim());
}
