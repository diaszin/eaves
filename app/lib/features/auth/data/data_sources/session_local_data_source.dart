import 'dart:convert';

import 'package:eaves/core/storage/secure_key_value_store.dart';
import 'package:eaves/features/auth/data/models/stored_session_model.dart';

/// Persistência local da sessão.
class SessionLocalDataSource {
  /// Cria o data source.
  const SessionLocalDataSource(this._store);

  /// Chave usada também pelo app React Native.
  static const String storageKey = 'auth.session';

  final KeyValueStore _store;

  /// Lê a sessão; `null` se não houver ou se o formato for inválido.
  Future<StoredSessionModel?> read() async {
    final raw = await _store.read(storageKey);
    if (raw == null) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;
      if (decoded['token'] is! String || decoded['expiresAt'] is! num) return null;
      return StoredSessionModel(token: decoded['token'] as String, expiresAt: (decoded['expiresAt'] as num).toInt());
    } on FormatException {
      return null;
    }
  }

  /// Grava a sessão.
  Future<void> write(StoredSessionModel session) => _store.write(storageKey, jsonEncode(session.toJson()));

  /// Apaga a sessão.
  Future<void> delete() => _store.delete(storageKey);
}
