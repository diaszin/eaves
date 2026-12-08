import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Tokens expostos via [ThemeExtension], acessíveis por `context.eaves`.
@immutable
class EavesTokens extends ThemeExtension<EavesTokens> {
  /// Cria os tokens. Use [EavesTokens.light].
  const EavesTokens({required this.brightness});

  /// Tema claro (o único suportado hoje).
  static const EavesTokens light = EavesTokens(brightness: Brightness.light);

  /// Brilho do tema.
  final Brightness brightness;

  /// Estilo tipográfico de uma variante.
  TextStyle text(EavesTextVariant variant) => variant.style;

  @override
  EavesTokens copyWith({Brightness? brightness}) => EavesTokens(brightness: brightness ?? this.brightness);

  @override
  EavesTokens lerp(EavesTokens? other, double t) => t < 0.5 ? this : (other ?? this);
}

/// Acesso aos tokens a partir do [BuildContext].
extension EavesThemeContext on BuildContext {
  /// Tokens do tema atual.
  EavesTokens get eaves => Theme.of(this).extension<EavesTokens>() ?? EavesTokens.light;

  /// Se o usuário pediu para reduzir animações.
  bool get eavesReduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;
}
