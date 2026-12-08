import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Item de menu com ícone, título, subtítulo e seta.
class EavesListTile extends StatelessWidget {
  /// Cria um item de menu.
  const EavesListTile({required this.icon, required this.title, required this.onPressed, this.subtitle, super.key});

  /// Ícone.
  final IconData icon;

  /// Título.
  final String title;

  /// Subtítulo opcional.
  final String? subtitle;

  /// Ação.
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return EavesPressable(
      onPressed: onPressed,
      semanticLabel: subtitle == null ? title : '$title. $subtitle',
      child: Container(
        padding: const EdgeInsets.all(EavesSpacing.sm),
        decoration: BoxDecoration(color: EavesColors.surface, borderRadius: EavesRadius.all(6)),
        child: Row(
          children: <Widget>[
            Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: EavesColors.secondaryMin, borderRadius: EavesRadius.all(6)),
              child: Icon(icon, size: 18, color: EavesColors.primaryMax),
            ),
            const SizedBox(width: EavesSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: EavesTextVariant.bodyLarge.style.copyWith(color: EavesColors.inkStrong)),
                  if (subtitle != null)
                    Text(subtitle!, style: EavesTextVariant.bodySmall.style.copyWith(color: EavesColors.muted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: EavesColors.muted),
          ],
        ),
      ),
    );
  }
}
