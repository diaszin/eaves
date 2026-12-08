import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Link textual (azul escuro).
class EavesLink extends StatelessWidget {
  /// Cria um link.
  const EavesLink({required this.label, required this.onPressed, this.emphasis = false, super.key});

  /// Texto.
  final String label;

  /// Ação.
  final VoidCallback? onPressed;

  /// Negrito e maior.
  final bool emphasis;

  @override
  Widget build(BuildContext context) {
    final variant = emphasis ? EavesTextVariant.subtitle : EavesTextVariant.body;
    return EavesPressable(
      preset: EavesPressablePreset.icon,
      onPressed: onPressed,
      semanticLabel: label,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: EavesSpacing.xs),
        child: Text(
          label,
          style: variant.style.copyWith(color: EavesColors.primaryMax, fontWeight: emphasis ? FontWeight.w700 : null),
        ),
      ),
    );
  }
}
