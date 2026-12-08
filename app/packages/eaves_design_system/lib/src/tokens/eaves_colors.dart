import 'package:flutter/widgets.dart';

/// Paleta oficial do Eaves.
///
/// Fonte única de cores do app. Fora deste pacote é proibido usar `Color(...)`
/// ou `Colors.*`; use sempre `context.eaves.colors` ou as constantes daqui.
@immutable
final class EavesColors {
  const EavesColors._();

  /// Azul principal claro (ações primárias).
  static const Color primaryMin = Color(0xFF76B5E1);

  /// Azul principal escuro (links, destaques).
  static const Color primaryMax = Color(0xFF19648C);

  /// Lilás claro (fundos das telas de autenticação e áreas suaves).
  static const Color secondaryMin = Color(0xFFFBF0FF);

  /// Roxo escuro (títulos de marca).
  static const Color secondaryMax = Color(0xFF65487A);

  /// Texto padrão.
  static const Color ink = Color(0xFF40484E);

  /// Texto de maior contraste.
  static const Color inkStrong = Color(0xFF1F1926);

  /// Texto secundário e ícones neutros.
  static const Color muted = Color(0xFF71787F);

  /// Erros e validações.
  static const Color error = Color(0xFFBB2727);

  /// Confirmações.
  static const Color success = Color(0xFF2E6F40);

  /// Superfícies (cards, inputs em fundo lilás).
  static const Color surface = Color(0xFFFFFFFF);

  /// Texto e ícones sobre fundos coloridos.
  static const Color onColor = Color(0xFFFFFFFF);

  /// Estado desabilitado e divisores (gray-300).
  static const Color disabled = Color(0xFFD1D5DB);

  /// Bordas neutras (gray-300).
  static const Color border = Color(0xFFD1D5DB);

  /// Azul de seleção (datas escolhidas) e base da cor dos avatares.
  static const Color accentBlue = Color(0xFF2563EB);

  /// Borda de seleção suave (blue-300).
  static const Color selectionBorder = Color(0xFF93C5FD);

  /// Fundo informativo (blue-100).
  static const Color infoSoft = Color(0xFFDBEAFE);

  /// Fundo de sucesso (green-100).
  static const Color successSoft = Color(0xFFDCFCE7);

  /// Texto de sucesso (green-700).
  static const Color successStrong = Color(0xFF15803D);

  /// Fundo de perigo (red-50).
  static const Color dangerSoft = Color(0xFFFEF2F2);

  /// Fundo de perigo para etiquetas (red-100).
  static const Color dangerTint = Color(0xFFFEE2E2);

  /// Ação destrutiva (red-600).
  static const Color danger = Color(0xFFDC2626);

  /// Texto de perigo (red-700).
  static const Color dangerStrong = Color(0xFFB91C1C);

  /// Vermelho do logotipo Microsoft.
  static const Color microsoftRed = Color(0xFFF25022);

  /// Sombra padrão.
  static const Color shadow = Color(0x1F000000);

  /// Véu atrás de bottom sheets.
  static const Color scrim = Color(0x66000000);

  /// Transparente.
  static const Color transparent = Color(0x00000000);
}
