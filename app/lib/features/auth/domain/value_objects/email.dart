/// Regras de e-mail.
abstract final class Email {
  static final RegExp _pattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  /// Se [value] tem formato de e-mail.
  static bool isValid(String value) => _pattern.hasMatch(value.trim());
}
