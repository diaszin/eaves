import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';

/// "Puxe para atualizar" com as cores da marca (adaptativo no iOS).
class EavesRefresh extends StatelessWidget {
  /// Envolve uma lista rolável [child].
  const EavesRefresh({required this.onRefresh, required this.child, super.key});

  /// Recarrega os dados.
  final RefreshCallback onRefresh;

  /// Lista rolável.
  final Widget child;

  @override
  Widget build(BuildContext context) => RefreshIndicator.adaptive(
    onRefresh: onRefresh,
    color: EavesColors.primaryMax,
    backgroundColor: EavesColors.surface,
    child: child,
  );
}
