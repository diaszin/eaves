import 'package:flutter/painting.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';

/// Tons de cor permitidos para texto e ícones.
enum EavesTextTone {
  /// Texto padrão.
  ink(EavesColors.ink),

  /// Texto de maior contraste.
  inkStrong(EavesColors.inkStrong),

  /// Texto secundário.
  muted(EavesColors.muted),

  /// Roxo da marca.
  brand(EavesColors.secondaryMax),

  /// Azul escuro (links).
  link(EavesColors.primaryMax),

  /// Sobre fundos coloridos.
  onColor(EavesColors.onColor),

  /// Erro.
  error(EavesColors.error),

  /// Sucesso.
  success(EavesColors.successStrong),

  /// Perigo.
  danger(EavesColors.dangerStrong),

  /// Texto desabilitado / riscado.
  disabled(EavesColors.muted);

  const EavesTextTone(this.color);

  /// Cor resolvida.
  final Color color;
}
