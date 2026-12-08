import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_shadows.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Área de texto longo sobre cartão branco (diário).
class EavesTextArea extends StatelessWidget {
  /// Cria uma área de texto.
  const EavesTextArea({
    this.controller,
    this.hint,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.autofocus = false,
    this.minLines = 8,
    this.semanticLabel,
    super.key,
  });

  /// Controlador.
  final TextEditingController? controller;

  /// Texto de exemplo.
  final String? hint;

  /// Validação.
  final FormFieldValidator<String>? validator;

  /// Mudança de valor.
  final ValueChanged<String>? onChanged;

  /// Somente leitura.
  final bool readOnly;

  /// Foco automático.
  final bool autofocus;

  /// Linhas mínimas visíveis.
  final int minLines;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(EavesRadius.sm)),
      borderSide: BorderSide.none,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: EavesColors.surface,
        borderRadius: EavesRadius.all(EavesRadius.sm),
        boxShadow: EavesShadows.sm,
      ),
      child: TextFormField(
        controller: controller,
        validator: validator,
        onChanged: onChanged,
        readOnly: readOnly,
        autofocus: autofocus,
        minLines: minLines,
        maxLines: null,
        keyboardType: TextInputType.multiline,
        textCapitalization: TextCapitalization.sentences,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        style: EavesTextVariant.bodyLarge.style.copyWith(color: EavesColors.inkStrong, fontSize: 15),
        decoration: InputDecoration(
          hintText: hint,
          hintMaxLines: 6,
          labelText: null,
          semanticCounterText: semanticLabel,
          hintStyle: EavesTextVariant.titleSmall.style.copyWith(color: EavesColors.muted),
          filled: true,
          fillColor: EavesColors.surface,
          contentPadding: const EdgeInsets.all(EavesSpacing.md),
          border: border,
          enabledBorder: border,
          focusedBorder: border,
          errorBorder: border,
          focusedErrorBorder: border,
          errorStyle: EavesTextVariant.caption.style.copyWith(color: EavesColors.error),
        ),
      ),
    );
  }
}
