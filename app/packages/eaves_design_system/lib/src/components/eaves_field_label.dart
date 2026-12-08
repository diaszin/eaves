import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Decoração compartilhada pelos campos do Eaves (uso interno do pacote).
final class EavesFieldStyle {
  const EavesFieldStyle._();

  /// Estilo do texto digitado.
  static TextStyle get input => EavesTextVariant.body.style.copyWith(color: EavesColors.inkStrong);

  /// Decoração padrão: fundo lilás, raio 12, sem borda.
  static InputDecoration decoration({
    String? hint,
    IconData? leadingIcon,
    Widget? trailing,
    Color fill = EavesColors.secondaryMin,
  }) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(EavesRadius.md)),
      borderSide: BorderSide.none,
    );
    return InputDecoration(
      hintText: hint,
      hintStyle: EavesTextVariant.body.style.copyWith(color: EavesColors.muted),
      filled: true,
      fillColor: fill,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: EavesSpacing.md, vertical: EavesSpacing.md),
      prefixIcon: leadingIcon == null ? null : Icon(leadingIcon, color: EavesColors.muted, size: 22),
      suffixIcon: trailing,
      border: border,
      enabledBorder: border,
      disabledBorder: border,
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(EavesRadius.md)),
        borderSide: BorderSide(color: EavesColors.primaryMin, width: 1.5),
      ),
      errorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(EavesRadius.md)),
        borderSide: BorderSide(color: EavesColors.error),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(EavesRadius.md)),
        borderSide: BorderSide(color: EavesColors.error, width: 1.5),
      ),
      errorStyle: EavesTextVariant.caption.style.copyWith(color: EavesColors.error),
      errorMaxLines: 3,
    );
  }
}

/// Rótulo acima de um campo, com opacidade reduzida quando desabilitado.
class EavesFieldLabel extends StatelessWidget {
  /// Cria o rótulo envolvendo [child].
  const EavesFieldLabel({required this.label, required this.child, this.enabled = true, super.key});

  /// Texto do rótulo.
  final String label;

  /// Campo.
  final Widget child;

  /// Se o campo está habilitado.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: enabled ? 1 : 0.55,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(label, style: EavesTextVariant.body.style.copyWith(color: EavesColors.inkStrong)),
          const SizedBox(height: EavesSpacing.sm),
          child,
        ],
      ),
    );
  }
}
