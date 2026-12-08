import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_shadows.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Tons de etiqueta.
enum EavesChipTone {
  /// Azul claro com texto azul escuro (data e hora).
  info(EavesColors.infoSoft, EavesColors.primaryMax),

  /// Verde (status "Agendado").
  success(EavesColors.successSoft, EavesColors.successStrong),

  /// Vermelho (status "Cancelado").
  danger(EavesColors.dangerTint, EavesColors.dangerStrong),

  /// Roxo com texto branco (emoção registrada).
  brand(EavesColors.secondaryMax, EavesColors.onColor),

  /// Lilás com texto roxo (papel do usuário).
  brandSoft(EavesColors.secondaryMin, EavesColors.secondaryMax),

  /// Branco com sombra e texto roxo (duração).
  neutral(EavesColors.surface, EavesColors.secondaryMax);

  const EavesChipTone(this.background, this.foreground);

  /// Fundo.
  final Color background;

  /// Texto.
  final Color foreground;
}

/// Etiqueta ou opção selecionável.
class EavesChip extends StatelessWidget {
  /// Etiqueta estática.
  const EavesChip.tag({required this.label, this.tone = EavesChipTone.info, this.icon, super.key})
    : selected = false,
      onPressed = null,
      _selectable = false;

  /// Opção selecionável (ex.: emoções do diário).
  const EavesChip.choice({required this.label, required this.selected, required this.onPressed, super.key})
    : tone = EavesChipTone.brandSoft,
      icon = null,
      _selectable = true;

  /// Texto.
  final String label;

  /// Tom (apenas etiquetas).
  final EavesChipTone tone;

  /// Ícone opcional (apenas etiquetas).
  final IconData? icon;

  /// Se está selecionada (apenas opções).
  final bool selected;

  /// Ação (apenas opções).
  final VoidCallback? onPressed;

  final bool _selectable;

  @override
  Widget build(BuildContext context) {
    if (!_selectable) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: EavesSpacing.sm, vertical: EavesSpacing.xs),
        decoration: BoxDecoration(
          color: tone.background,
          borderRadius: EavesRadius.all(EavesRadius.xs),
          boxShadow: tone == EavesChipTone.neutral ? EavesShadows.sm : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (icon != null) ...<Widget>[
              Icon(icon, size: 14, color: tone.foreground),
              const SizedBox(width: EavesSpacing.xs),
            ],
            Flexible(
              child: Text(
                label,
                style: EavesTextVariant.caption.style.copyWith(color: tone.foreground, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      );
    }

    return EavesPressable(
      onPressed: onPressed,
      selected: selected,
      semanticLabel: label,
      child: AnimatedContainer(
        duration: EavesMotion.select,
        constraints: const BoxConstraints(minWidth: 80, minHeight: 36),
        padding: const EdgeInsets.symmetric(horizontal: EavesSpacing.lg),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? EavesColors.primaryMax : EavesColors.secondaryMin,
          borderRadius: EavesRadius.all(EavesRadius.sm),
          border: Border.all(color: selected ? EavesColors.primaryMax : EavesColors.inkStrong, width: 0.6),
        ),
        child: Text(
          label,
          style: EavesTextVariant.bodyStrong.style.copyWith(
            color: selected ? EavesColors.onColor : EavesColors.inkStrong,
          ),
        ),
      ),
    );
  }
}
