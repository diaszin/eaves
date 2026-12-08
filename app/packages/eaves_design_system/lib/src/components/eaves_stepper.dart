import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Indicador de progresso de um fluxo em etapas.
class EavesStepper extends StatelessWidget {
  /// Cria o indicador. [current] começa em 1.
  const EavesStepper({required this.current, required this.total, this.labels, super.key})
    : assert(current >= 1 && current <= total, 'current deve estar entre 1 e total');

  /// Etapa atual (1..total).
  final int current;

  /// Total de etapas.
  final int total;

  /// Nomes das etapas (opcional).
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final label = labels != null && labels!.length >= current ? ' · ${labels![current - 1]}' : '';
    return Semantics(
      label: 'Etapa $current de $total$label',
      child: ExcludeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                for (var step = 1; step <= total; step++) ...<Widget>[
                  if (step > 1) const SizedBox(width: EavesSpacing.xs),
                  Expanded(
                    child: AnimatedContainer(
                      duration: EavesMotion.state,
                      height: 4,
                      decoration: BoxDecoration(
                        color: step <= current ? EavesColors.primaryMax : EavesColors.border,
                        borderRadius: EavesRadius.all(EavesRadius.pill),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: EavesSpacing.xs),
            Text(
              'Etapa $current de $total$label',
              style: EavesTextVariant.caption.style.copyWith(color: EavesColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
