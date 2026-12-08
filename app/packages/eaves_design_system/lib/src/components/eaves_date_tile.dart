import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Opção de dia em uma faixa horizontal de datas.
class EavesDateTile extends StatelessWidget {
  /// Cria uma opção de dia.
  const EavesDateTile({
    required this.weekday,
    required this.date,
    required this.selected,
    required this.onPressed,
    this.loading = false,
    this.semanticLabel,
    super.key,
  });

  /// Dia da semana abreviado (ex.: "Seg").
  final String weekday;

  /// Data curta (ex.: "08/12").
  final String date;

  /// Se está selecionada.
  final bool selected;

  /// Ação.
  final VoidCallback? onPressed;

  /// Mostra progresso no lugar do texto.
  final bool loading;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? EavesColors.onColor : EavesColors.inkStrong;
    return EavesPressable(
      onPressed: onPressed,
      selected: selected,
      semanticLabel: semanticLabel ?? '$weekday, $date',
      child: AnimatedContainer(
        duration: EavesMotion.select,
        width: EavesSizes.dateTileWidth,
        constraints: const BoxConstraints(minHeight: EavesSizes.dateTileHeight),
        padding: const EdgeInsets.symmetric(horizontal: EavesSpacing.sm, vertical: EavesSpacing.xs),
        decoration: BoxDecoration(
          color: selected ? EavesColors.accentBlue : EavesColors.transparent,
          borderRadius: EavesRadius.all(EavesRadius.sm),
          border: Border.all(color: selected ? EavesColors.accentBlue : EavesColors.border),
        ),
        alignment: Alignment.center,
        child: loading
            ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: selected ? EavesColors.onColor : EavesColors.accentBlue,
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(weekday, style: EavesTextVariant.body.style.copyWith(color: foreground)),
                  Text(
                    date,
                    style: EavesTextVariant.body.style.copyWith(color: foreground, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
      ),
    );
  }
}
