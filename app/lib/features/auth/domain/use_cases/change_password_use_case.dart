import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Troca a senha do usuário autenticado.
class ChangePasswordUseCase {
  /// Cria o caso de uso.
  const ChangePasswordUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<void>> call({required String oldPassword, required String newPassword}) =>
      _auth.changePassword(oldPassword: oldPassword, newPassword: newPassword);
}
