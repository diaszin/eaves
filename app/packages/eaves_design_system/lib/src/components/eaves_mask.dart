import 'package:flutter/services.dart';

/// Máscaras brasileiras para campos numéricos.
enum EavesMask {
  /// CPF: 000.000.000-00.
  cpf(<String>['###.###.###-##']),

  /// Telefone: (00) 0000-0000 ou (00) 00000-0000.
  phone(<String>['(##) ####-####', '(##) #####-####']),

  /// CEP: 00000-000.
  cep(<String>['#####-###']);

  const EavesMask(this.patterns);

  /// Padrões em ordem crescente de dígitos (`#` = dígito).
  final List<String> patterns;

  /// Quantidade máxima de dígitos.
  int get maxDigits => _digitsIn(patterns.last);

  /// Remove tudo que não é dígito.
  static String unmask(String value) => value.replaceAll(RegExp(r'\D'), '');

  /// Aplica a máscara a [value] (que pode já estar mascarado).
  String format(String value) {
    var digits = unmask(value);
    if (digits.length > maxDigits) digits = digits.substring(0, maxDigits);
    if (digits.isEmpty) return '';

    final pattern = patterns.firstWhere(
      (candidate) => _digitsIn(candidate) >= digits.length,
      orElse: () => patterns.last,
    );

    final buffer = StringBuffer();
    var index = 0;
    for (final char in pattern.split('')) {
      if (index >= digits.length) break;
      if (char == '#') {
        buffer.write(digits[index]);
        index++;
      } else {
        buffer.write(char);
      }
    }
    return buffer.toString();
  }

  /// Formatter para `TextField.inputFormatters`.
  TextInputFormatter get formatter => _EavesMaskFormatter(this);

  static int _digitsIn(String pattern) => '#'.allMatches(pattern).length;
}

class _EavesMaskFormatter extends TextInputFormatter {
  _EavesMaskFormatter(this.mask);

  final EavesMask mask;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final formatted = mask.format(newValue.text);
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
