/// Regras de CPF.
abstract final class Cpf {
  /// Só os dígitos de [value].
  static String digits(String value) => value.replaceAll(RegExp(r'\D'), '');

  /// Valida os dígitos verificadores de um CPF (com ou sem máscara).
  static bool isValid(String value) {
    final cpf = digits(value);
    if (cpf.length != 11 || RegExp(r'^(\d)\1{10}$').hasMatch(cpf)) return false;

    final numbers = cpf.split('').map(int.parse).toList();
    int checkDigit(int length) {
      var sum = 0;
      for (var index = 0; index < length; index++) {
        sum += numbers[index] * (length + 1 - index);
      }
      final rest = (sum * 10) % 11;
      return rest == 10 ? 0 : rest;
    }

    return checkDigit(9) == numbers[9] && checkDigit(10) == numbers[10];
  }
}
