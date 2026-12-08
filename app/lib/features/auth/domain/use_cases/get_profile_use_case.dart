import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Busca o perfil do usuário autenticado.
class GetProfileUseCase {
  /// Cria o caso de uso.
  const GetProfileUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<UserProfile>> call() => _auth.getProfile();
}
