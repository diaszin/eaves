import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';

/// Restaura a sessão salva, se ainda for válida.
class RestoreSessionUseCase {
  /// Cria o caso de uso.
  const RestoreSessionUseCase(this._session);

  final SessionRepository _session;

  /// Executa.
  Future<AuthSession?> call() => _session.restore();
}
