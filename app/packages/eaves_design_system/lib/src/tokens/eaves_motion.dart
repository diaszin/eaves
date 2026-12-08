import 'package:flutter/animation.dart';

/// Durações e curvas de animação.
///
/// Todos os componentes respeitam `MediaQuery.disableAnimationsOf(context)`.
final class EavesMotion {
  const EavesMotion._();

  /// Pressionar (90 ms).
  static const Duration pressIn = Duration(milliseconds: 90);

  /// Mudanças de estado: hover, desabilitado (180 ms).
  static const Duration state = Duration(milliseconds: 180);

  /// Seleção de opções (150 ms).
  static const Duration select = Duration(milliseconds: 150);

  /// Transição entre telas (300 ms).
  static const Duration page = Duration(milliseconds: 300);

  /// Entrada de itens de lista (250 ms).
  static const Duration entrance = Duration(milliseconds: 250);

  /// Atraso entre itens de lista (70 ms).
  static const Duration stagger = Duration(milliseconds: 70);

  /// Troca de texto com fade (350 ms).
  static const Duration crossFade = Duration(milliseconds: 350);

  /// Curva padrão.
  static const Curve standard = Curves.easeOutCubic;

  /// Curva de retorno ao soltar (mola suave).
  static const Curve release = Curves.easeOutBack;
}
