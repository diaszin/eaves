import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_text_tone.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';

/// Tamanhos de ícone.
enum EavesIconSize {
  /// 16 px.
  sm(EavesSizes.iconSm),

  /// 20 px.
  md(EavesSizes.iconMd),

  /// 24 px.
  lg(EavesSizes.iconLg),

  /// 64 px.
  xl(EavesSizes.iconXl);

  const EavesIconSize(this.value);

  /// Valor em pontos lógicos.
  final double value;
}

/// Ícone com tamanho e tom da paleta.
class EavesIcon extends StatelessWidget {
  /// Cria um ícone.
  const EavesIcon(
    this.icon, {
    this.size = EavesIconSize.lg,
    this.tone = EavesTextTone.muted,
    this.semanticLabel,
    super.key,
  });

  /// Ícone (Material `Icons.*` ou Font Awesome).
  final IconData icon;

  /// Tamanho.
  final EavesIconSize size;

  /// Cor.
  final EavesTextTone tone;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Icon(icon, size: size.value, color: tone.color, semanticLabel: semanticLabel);
}
