import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';

/// Barra superior padrão.
class EavesAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Cria a barra superior.
  const EavesAppBar({required this.title, this.actions = const <Widget>[], this.leading, super.key});

  /// Título.
  final String title;

  /// Ações à direita.
  final List<Widget> actions;

  /// Substitui o botão de voltar.
  final Widget? leading;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      leading: leading,
      actions: <Widget>[
        ...actions,
        const SizedBox(width: EavesSpacing.sm),
      ],
    );
  }
}
