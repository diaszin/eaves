import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_mask.dart';
import 'package:eaves_design_system/src/components/eaves_text_field.dart';

/// Campo numérico com máscara brasileira (CPF, telefone, CEP).
///
/// O controlador guarda o texto mascarado; use [EavesMask.unmask] para obter
/// apenas os dígitos.
class EavesMaskedField extends StatelessWidget {
  /// Cria um campo mascarado.
  const EavesMaskedField({
    required this.label,
    required this.mask,
    this.controller,
    this.hint,
    this.validator,
    this.onChanged,
    this.textInputAction,
    super.key,
  });

  /// Rótulo.
  final String label;

  /// Máscara.
  final EavesMask mask;

  /// Controlador.
  final TextEditingController? controller;

  /// Exemplo.
  final String? hint;

  /// Validação (recebe o texto mascarado).
  final FormFieldValidator<String>? validator;

  /// Mudança de valor (texto mascarado).
  final ValueChanged<String>? onChanged;

  /// Ação do teclado.
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return EavesTextField(
      label: label,
      controller: controller,
      hint: hint,
      validator: validator,
      onChanged: onChanged,
      textInputAction: textInputAction,
      keyboardType: mask == EavesMask.phone ? TextInputType.phone : TextInputType.number,
      inputFormatters: [mask.formatter],
      autofillHints: switch (mask) {
        EavesMask.phone => const <String>[AutofillHints.telephoneNumber],
        EavesMask.cep => const <String>[AutofillHints.postalCode],
        EavesMask.cpf => null,
      },
    );
  }
}
