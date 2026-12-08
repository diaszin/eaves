import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_shadows.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Opção de horário (ex.: "08:00 a 09:00").
class EavesSlotTile extends StatelessWidget {
  /// Cria uma opção de horário.
  const EavesSlotTile({
    required this.title,
    required this.selected,
    required this.onPressed,
    this.selectedCaption = 'Horário escolhido',
    super.key,
  });

  /// Texto principal.
  final String title;

  /// Se está selecionada.
  final bool selected;

  /// Ação.
  final VoidCallback? onPressed;

  /// Legenda exibida quando selecionada.
  final String selectedCaption;

  @override
  Widget build(BuildContext context) {
    return EavesPressable(
      onPressed: onPressed,
      selected: selected,
      semanticLabel: title,
      child: AnimatedContainer(
        duration: EavesMotion.select,
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.all(EavesSpacing.sm),
        decoration: BoxDecoration(
          color: EavesColors.surface,
          borderRadius: EavesRadius.all(6),
          boxShadow: EavesShadows.sm,
          border: Border.all(color: selected ? EavesColors.selectionBorder : EavesColors.transparent),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              title,
              style: EavesTextVariant.subtitle.style.copyWith(
                color: EavesColors.inkStrong,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (selected)
              Text(selectedCaption, style: EavesTextVariant.caption.style.copyWith(color: EavesColors.muted)),
          ],
        ),
      ),
    );
  }
}
