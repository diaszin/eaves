import 'package:eaves/features/auth/domain/repositories/session_repository.dart';

/// Encerra a sessão no dispositivo.
class SignOutUseCase {
  /// Cria o caso de uso.
  const SignOutUseCase(this._session);

  final SessionRepository _session;

  /// Executa.
  Future<void> call() => _session.clear();
}
