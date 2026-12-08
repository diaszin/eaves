import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_logo.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Cabeçalho de marca: logotipo, título e subtítulo centralizados.
class EavesBrandHeader extends StatelessWidget {
  /// Cria o cabeçalho.
  const EavesBrandHeader({required this.title, this.subtitle, super.key});

  /// Título.
  final String title;

  /// Subtítulo.
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const EavesLogo(),
        const SizedBox(height: EavesSpacing.xs),
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: EavesTextVariant.display.style.copyWith(color: EavesColors.secondaryMax),
          ),
        ),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: EavesSpacing.xs),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: EavesTextVariant.bodySmall.style.copyWith(color: EavesColors.ink),
          ),
        ],
      ],
    );
  }
}
