import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_button.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Estado vazio ou de erro com ação opcional de tentar novamente.
class EavesEmptyState extends StatelessWidget {
  /// Cria o estado vazio.
  const EavesEmptyState({
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  /// Estado de erro com "Tentar novamente".
  const EavesEmptyState.error({required this.message, required VoidCallback onRetry, super.key})
    : icon = Icons.cloud_off_outlined,
      actionLabel = 'Tentar novamente',
      onAction = onRetry;

  /// Mensagem.
  final String message;

  /// Ícone.
  final IconData icon;

  /// Rótulo da ação.
  final String? actionLabel;

  /// Ação.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: EavesSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 40, color: EavesColors.muted),
          const SizedBox(height: EavesSpacing.sm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: EavesTextVariant.body.style.copyWith(color: EavesColors.muted),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(height: EavesSpacing.md),
            EavesButton(
              label: actionLabel!,
              onPressed: onAction,
              variant: EavesButtonVariant.neutral,
              size: EavesButtonSize.md,
              expand: false,
            ),
          ],
        ],
      ),
    );
  }
}
