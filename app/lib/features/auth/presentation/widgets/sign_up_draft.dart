import 'package:flutter/widgets.dart';

import 'package:eaves/features/auth/domain/value_objects/income_bracket.dart';
import 'package:eaves/features/auth/domain/value_objects/race.dart';

/// Rascunho do cadastro compartilhado entre as etapas.
class SignUpDraft {
  /// Cria o rascunho, opcionalmente com o e-mail vindo do login Microsoft.
  SignUpDraft({String? email}) : email = TextEditingController(text: email ?? '');

  /// Nome completo.
  final TextEditingController fullName = TextEditingController();

  /// CPF (mascarado).
  final TextEditingController document = TextEditingController();

  /// Telefone de emergência (mascarado).
  final TextEditingController emergencyPhone = TextEditingController();

  /// CEP (mascarado).
  final TextEditingController cep = TextEditingController();

  /// E-mail.
  final TextEditingController email;

  /// Senha.
  final TextEditingController password = TextEditingController();

  /// Confirmação da senha.
  final TextEditingController confirmPassword = TextEditingController();

  /// Data de nascimento.
  DateTime? birthDate;

  /// Raça.
  Race race = Race.values.first;

  /// Faixa de renda.
  IncomeBracket incomeBracket = IncomeBracket.values.first;

  /// Libera os controladores.
  void dispose() {
    for (final controller in <TextEditingController>[
      fullName,
      document,
      emergencyPhone,
      cep,
      email,
      password,
      confirmPassword,
    ]) {
      controller.dispose();
    }
  }
}
