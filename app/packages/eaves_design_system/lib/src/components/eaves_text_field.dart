import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_field_label.dart';

/// Campo de texto com rótulo.
///
/// Valida ao sair do campo (como o app RN fazia no `onBlur`).
class EavesTextField extends StatelessWidget {
  /// Cria um campo de texto.
  const EavesTextField({
    required this.label,
    this.controller,
    this.initialValue,
    this.hint,
    this.leadingIcon,
    this.trailing,
    this.validator,
    this.onChanged,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.enabled = true,
    this.obscureText = false,
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
    this.onSubmitted,
    super.key,
  });

  /// Rótulo acima do campo.
  final String label;

  /// Controlador (opcional).
  final TextEditingController? controller;

  /// Valor inicial quando não há [controller].
  final String? initialValue;

  /// Texto de exemplo.
  final String? hint;

  /// Ícone à esquerda.
  final IconData? leadingIcon;

  /// Widget à direita (ex.: alternar visibilidade).
  final Widget? trailing;

  /// Validação; retorna a mensagem de erro ou `null`.
  final FormFieldValidator<String>? validator;

  /// Mudança de valor.
  final ValueChanged<String>? onChanged;

  /// Teclado.
  final TextInputType? keyboardType;

  /// Ação do teclado.
  final TextInputAction? textInputAction;

  /// Dicas de preenchimento automático.
  final Iterable<String>? autofillHints;

  /// Formatadores (máscaras).
  final List<TextInputFormatter>? inputFormatters;

  /// Se o campo aceita edição.
  final bool enabled;

  /// Oculta o texto (senhas).
  final bool obscureText;

  /// Autocorreção.
  final bool autocorrect;

  /// Capitalização automática.
  final TextCapitalization textCapitalization;

  /// Envio pelo teclado.
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return EavesFieldLabel(
      label: label,
      enabled: enabled,
      child: TextFormField(
        controller: controller,
        initialValue: controller == null ? initialValue : null,
        enabled: enabled,
        obscureText: obscureText,
        autocorrect: autocorrect && !obscureText,
        enableSuggestions: !obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        textCapitalization: textCapitalization,
        autofillHints: enabled ? autofillHints : null,
        inputFormatters: inputFormatters,
        validator: validator,
        onChanged: onChanged,
        onFieldSubmitted: onSubmitted,
        autovalidateMode: AutovalidateMode.onUnfocus,
        style: EavesFieldStyle.input,
        decoration: EavesFieldStyle.decoration(hint: hint, leadingIcon: leadingIcon, trailing: trailing),
      ),
    );
  }
}
