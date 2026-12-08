/// Regras de senha.
abstract final class Password {
  /// Tamanho mínimo.
  static const int minLength = 8;

  /// Se [value] atende ao tamanho mínimo.
  static bool hasMinLength(String value) => value.length >= minLength;
}
