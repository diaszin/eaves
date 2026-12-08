import 'package:flutter/widgets.dart';

/// Raios de borda.
final class EavesRadius {
  const EavesRadius._();

  /// 4 px — etiquetas.
  static const double xs = 4;

  /// 8 px — cards de lista e opções.
  static const double sm = 8;

  /// 12 px — inputs e botões.
  static const double md = 12;

  /// 16 px — cards de profissional.
  static const double lg = 16;

  /// 24 px — cards de formulário.
  static const double xl = 24;

  /// Totalmente arredondado.
  static const double pill = 999;

  /// Atalho para [BorderRadius] circular.
  static BorderRadius all(double radius) => BorderRadius.all(Radius.circular(radius));
}
