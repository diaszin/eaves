import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Divisor horizontal com texto ao centro (ex.: "ou continue com").
class EavesDividerLabel extends StatelessWidget {
  /// Cria o divisor.
  const EavesDividerLabel(this.label, {super.key});

  /// Texto.
  final String label;

  @override
  Widget build(BuildContext context) {
    const line = Expanded(child: Divider(thickness: 2, color: EavesColors.border));
    return Row(
      children: <Widget>[
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: EavesSpacing.sm),
          child: Text(label, style: EavesTextVariant.body.style.copyWith(color: EavesColors.muted)),
        ),
        line,
      ],
    );
  }
}
