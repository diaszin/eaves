import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

/// Seção do menu do perfil com título e itens.
class ProfileMenuSection extends StatelessWidget {
  /// Cria a seção.
  const ProfileMenuSection({required this.title, required this.items, super.key});

  /// Título.
  final String title;

  /// Itens ([EavesListTile]).
  final List<Widget> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: EavesSpacing.sm,
      children: <Widget>[
        EavesText(title, variant: EavesTextVariant.subtitle, tone: EavesTextTone.inkStrong),
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: EavesSpacing.xs, children: items),
      ],
    );
  }
}
