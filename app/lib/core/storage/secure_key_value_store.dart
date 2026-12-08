import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Armazenamento chave-valor persistente.
abstract interface class KeyValueStore {
  /// Lê o valor de [key].
  Future<String?> read(String key);

  /// Grava [value] em [key].
  Future<void> write(String key, String value);

  /// Remove [key].
  Future<void> delete(String key);
}

/// Implementação segura (Keychain/Keystore; WebCrypto no web).
class SecureKeyValueStore implements KeyValueStore {
  /// Cria o armazenamento.
  SecureKeyValueStore([FlutterSecureStorage? storage]) : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) => _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}
