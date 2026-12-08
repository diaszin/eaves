import 'package:jwt_decoder/jwt_decoder.dart';

import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/utils/clock.dart';
import 'package:eaves/features/auth/data/data_sources/session_local_data_source.dart';
import 'package:eaves/features/auth/data/models/stored_session_model.dart';
import 'package:eaves/features/auth/domain/entities/auth_session.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';
import 'package:eaves/features/auth/domain/entities/auth_user.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

/// Implementação de [SessionRepository] com armazenamento seguro e JWT.
class SessionRepositoryImpl implements SessionRepository {
  /// Cria o repositório.
  SessionRepositoryImpl(this._local, {Clock clock = systemClock})
    : _clock = clock; // ignore: prefer_initializing_formals

  final SessionLocalDataSource _local;
  final Clock _clock;

  @override
  Future<AuthSession?> restore() async {
    final stored = await _local.read();
    if (stored == null) {
      await _local.delete();
      return null;
    }

    final session = _toSession(stored.token, DateTime.fromMillisecondsSinceEpoch(stored.expiresAt));
    if (session == null || session.isExpiredAt(_clock())) {
      await _local.delete();
      return null;
    }
    return session;
  }

  @override
  Future<Result<AuthSession>> save(AuthToken token) async {
    if (token.expiresInSeconds <= 0) {
      return const Result.err(UnexpectedFailure('A resposta de autenticação tem validade inválida.'));
    }
    final expiresAt = _clock().add(Duration(seconds: token.expiresInSeconds));
    final session = _toSession(token.accessToken, expiresAt);
    if (session == null) {
      return const Result.err(UnexpectedFailure('O token de acesso recebido é inválido.'));
    }
    await _local.write(StoredSessionModel(token: token.accessToken, expiresAt: expiresAt.millisecondsSinceEpoch));
    return Result.ok(session);
  }

  @override
  Future<void> clear() => _local.delete();

  /// Decodifica o JWT; `null` se for inválido ou já expirado pelo `exp`.
  AuthSession? _toSession(String token, DateTime storedExpiry) {
    final Map<String, dynamic> claims;
    try {
      claims = JwtDecoder.decode(token);
    } on FormatException {
      return null;
    }

    var expiresAt = storedExpiry;
    final exp = claims['exp'];
    if (exp is num) {
      final tokenExpiry = DateTime.fromMillisecondsSinceEpoch(exp.toInt() * 1000);
      if (tokenExpiry.isBefore(expiresAt)) expiresAt = tokenExpiry;
    }

    final profile = claims['profile'];
    final profileMap = profile is Map ? profile : const <String, Object?>{};
    return AuthSession(
      accessToken: token,
      expiresAt: expiresAt,
      user: AuthUser(
        id: '${claims['sub'] ?? ''}',
        fullName: (profileMap['fullname'] as String?) ?? '',
        role: UserRole.fromApi(profileMap['role'] as String?),
      ),
    );
  }
}
