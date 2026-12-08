import 'package:eaves/features/auth/domain/value_objects/birth_date.dart';
import 'package:eaves/features/auth/domain/value_objects/cpf.dart';
import 'package:eaves/features/auth/domain/value_objects/email.dart';
import 'package:eaves/features/auth/domain/value_objects/password.dart';

/// Validações de formulário com as mensagens do app (pt-BR).
abstract final class AuthValidators {
  /// E-mail obrigatório e válido.
  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'O e-mail é obrigatório';
    if (!Email.isValid(text)) return 'Informe um e-mail válido';
    return null;
  }

  /// Senha obrigatória com tamanho mínimo.
  static String? password(String? value, {String label = 'A senha'}) {
    final text = value ?? '';
    if (text.trim().isEmpty) return '$label é obrigatória';
    if (!Password.hasMinLength(text)) return 'A senha deve ter no mínimo ${Password.minLength} caracteres';
    return null;
  }

  /// Confirmação igual a [original].
  static String? confirmation(
    String? value,
    String original, {
    String empty = 'Confirme sua senha',
    String mismatch = 'As senhas não coincidem',
  }) {
    if ((value ?? '').isEmpty) return empty;
    if (value != original) return mismatch;
    return null;
  }

  /// Nome e sobrenome.
  static String? fullName(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'O nome é obrigatório';
    if (text.split(RegExp(r'\s+')).length <= 1) return 'Insira o nome e sobrenome';
    return null;
  }

  /// CPF válido.
  static String? cpf(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return 'CPF é obrigatório';
    if (!Cpf.isValid(text)) return 'O CPF não é válido';
    return null;
  }

  /// Maioridade.
  static String? birthDate(DateTime? value, DateTime today) {
    if (value == null) return 'Data de nascimento é obrigatória';
    if (!BirthDate.isAdult(value, today)) return 'É necessário ter pelo menos 18 anos para prosseguir';
    return null;
  }

  /// Campo obrigatório genérico.
  static String? required(String? value, String message) => (value == null || value.trim().isEmpty) ? message : null;
}
