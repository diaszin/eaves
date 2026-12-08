import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/profile_update.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';

/// Altera dados do perfil.
class UpdateProfileUseCase {
  /// Cria o caso de uso.
  const UpdateProfileUseCase(this._auth);

  final AuthRepository _auth;

  /// Executa.
  Future<Result<void>> call(ProfileUpdate update) => _auth.updateProfile(update);
}
