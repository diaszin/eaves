import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';

/// Persistência da sessão no dispositivo.
abstract interface class SessionRepository {
  /// Restaura a sessão salva, se ainda for válida. Remove sessões inválidas.
  Future<AuthSession?> restore();

  /// Salva o [token] e retorna a sessão correspondente.
  Future<Result<AuthSession>> save(AuthToken token);

  /// Apaga a sessão.
  Future<void> clear();
}
