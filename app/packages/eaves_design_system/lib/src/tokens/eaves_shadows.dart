import 'package:flutter/painting.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';

/// Sombras.
final class EavesShadows {
  const EavesShadows._();

  /// Sem sombra.
  static const List<BoxShadow> none = <BoxShadow>[];

  /// Sombra sutil (cards, inputs de texto longo).
  static const List<BoxShadow> sm = <BoxShadow>[
    BoxShadow(color: EavesColors.shadow, blurRadius: 3, offset: Offset(0, 1)),
  ];

  /// Sombra de cards elevados.
  static const List<BoxShadow> md = <BoxShadow>[
    BoxShadow(color: EavesColors.shadow, blurRadius: 8, offset: Offset(0, 3)),
  ];
}
