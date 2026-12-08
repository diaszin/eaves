import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Cadastro de nova conta.
class SignUpUseCase {
  /// Cria o caso de uso.
  const SignUpUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<void>> call(SignUpData data) => _auth.signUp(data);
}
