import 'package:eaves/core/storage/secure_key_value_store.dart';

/// [KeyValueStore] em memória para testes.
class MemoryKeyValueStore implements KeyValueStore {
  /// Valores gravados.
  final Map<String, String> values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;

  @override
  Future<void> delete(String key) async => values.remove(key);
}
