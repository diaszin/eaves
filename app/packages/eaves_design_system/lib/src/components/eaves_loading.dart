import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Indicador de carregamento centralizado.
class EavesLoading extends StatelessWidget {
  /// Cria o indicador.
  const EavesLoading({this.label, super.key});

  /// Texto abaixo do indicador.
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(EavesSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            CircularProgressIndicator(semanticsLabel: label ?? 'Carregando'),
            if (label != null) ...<Widget>[
              const SizedBox(height: EavesSpacing.md),
              Text(label!, style: EavesTextVariant.body.style.copyWith(color: EavesColors.muted)),
            ],
          ],
        ),
      ),
    );
  }
}
