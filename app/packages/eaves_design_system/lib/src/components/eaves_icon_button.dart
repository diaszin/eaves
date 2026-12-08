import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';

/// Variantes de botão de ícone.
enum EavesIconButtonVariant {
  /// Círculo azul escuro com ícone branco (ex.: perfil no cabeçalho).
  filled,

  /// Só o ícone.
  plain,
}

/// Botão de ícone com área de toque mínima de 44 px.
class EavesIconButton extends StatelessWidget {
  /// Cria um botão de ícone.
  const EavesIconButton({
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.variant = EavesIconButtonVariant.plain,
    this.loading = false,
    super.key,
  });

  /// Ícone.
  final IconData icon;

  /// Ação; `null` desabilita.
  final VoidCallback? onPressed;

  /// Rótulo obrigatório para leitores de tela.
  final String semanticLabel;

  /// Variante.
  final EavesIconButtonVariant variant;

  /// Mostra progresso no lugar do ícone.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final filled = variant == EavesIconButtonVariant.filled;
    final Widget glyph = loading
        ? const SizedBox.square(dimension: EavesSizes.iconMd, child: CircularProgressIndicator(strokeWidth: 2))
        : Icon(
            icon,
            size: filled ? EavesSizes.iconMd : EavesSizes.iconLg,
            color: filled ? EavesColors.onColor : EavesColors.inkStrong,
          );

    return EavesPressable(
      preset: EavesPressablePreset.icon,
      onPressed: loading ? null : onPressed,
      semanticLabel: semanticLabel,
      child: SizedBox.square(
        dimension: EavesSizes.minTapTarget,
        child: Center(
          child: filled
              ? Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(color: EavesColors.primaryMax, shape: BoxShape.circle),
                  alignment: Alignment.center,
                  child: glyph,
                )
              : glyph,
        ),
      ),
    );
  }
}
