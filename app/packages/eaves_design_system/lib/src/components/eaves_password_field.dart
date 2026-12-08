import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_text_field.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';

/// Campo de senha com botão para mostrar/ocultar.
class EavesPasswordField extends StatefulWidget {
  /// Cria um campo de senha.
  const EavesPasswordField({
    required this.label,
    this.controller,
    this.validator,
    this.onChanged,
    this.showLeadingIcon = true,
    this.isNewPassword = false,
    this.textInputAction,
    this.onSubmitted,
    super.key,
  });

  /// Rótulo.
  final String label;

  /// Controlador.
  final TextEditingController? controller;

  /// Validação.
  final FormFieldValidator<String>? validator;

  /// Mudança de valor.
  final ValueChanged<String>? onChanged;

  /// Mostra o cadeado à esquerda.
  final bool showLeadingIcon;

  /// Se é uma senha nova (ajusta o preenchimento automático).
  final bool isNewPassword;

  /// Ação do teclado.
  final TextInputAction? textInputAction;

  /// Envio pelo teclado.
  final ValueChanged<String>? onSubmitted;

  @override
  State<EavesPasswordField> createState() => _EavesPasswordFieldState();
}

class _EavesPasswordFieldState extends State<EavesPasswordField> {
  bool _obscured = true;

  @override
  Widget build(BuildContext context) {
    return EavesTextField(
      label: widget.label,
      controller: widget.controller,
      validator: widget.validator,
      onChanged: widget.onChanged,
      obscureText: _obscured,
      textInputAction: widget.textInputAction,
      onSubmitted: widget.onSubmitted,
      keyboardType: TextInputType.visiblePassword,
      autofillHints: <String>[if (widget.isNewPassword) AutofillHints.newPassword else AutofillHints.password],
      leadingIcon: widget.showLeadingIcon ? Icons.lock_outline : null,
      trailing: IconButton(
        tooltip: _obscured ? 'Mostrar senha' : 'Ocultar senha',
        onPressed: () => setState(() => _obscured = !_obscured),
        icon: Icon(_obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: EavesColors.muted),
      ),
    );
  }
}
