import 'package:flutter/painting.dart';

/// Famílias tipográficas do Eaves.
enum EavesFont {
  /// Manrope — títulos, rótulos e botões.
  primary('Manrope'),

  /// Open Sans — textos corridos.
  secondary('OpenSans');

  const EavesFont(this.family);

  /// Nome da família registrado no pubspec do pacote.
  final String family;
}

/// Estilos tipográficos nomeados.
///
/// É a única escala permitida no app: `TextStyle(...)` fora deste pacote é
/// bloqueado pelo lint. Use `EavesText` com uma destas variantes.
enum EavesTextVariant {
  /// 30 / Manrope Bold — títulos das telas de autenticação.
  display(EavesFont.primary, 30, FontWeight.w700, 1.2),

  /// 24 / Manrope Regular — saudação da home.
  greeting(EavesFont.primary, 24, FontWeight.w400, 1.3),

  /// 22 / Manrope Bold — títulos de seção grandes.
  headline(EavesFont.primary, 22, FontWeight.w700, 1.3),

  /// 19 / Manrope Bold — títulos de bloco.
  title(EavesFont.primary, 19, FontWeight.w700, 1.3),

  /// 18 / Open Sans SemiBold — perguntas e destaques.
  titleSmall(EavesFont.secondary, 18, FontWeight.w600, 1.35),

  /// 16 / Manrope SemiBold — subtítulos e nomes.
  subtitle(EavesFont.primary, 16, FontWeight.w600, 1.35),

  /// 16 / Open Sans Regular — texto de destaque.
  bodyLarge(EavesFont.secondary, 16, FontWeight.w400, 1.45),

  /// 14 / Open Sans Regular — texto padrão.
  body(EavesFont.secondary, 14, FontWeight.w400, 1.45),

  /// 14 / Open Sans SemiBold — texto padrão enfatizado.
  bodyStrong(EavesFont.secondary, 14, FontWeight.w600, 1.45),

  /// 13 / Open Sans Regular — textos de apoio.
  bodySmall(EavesFont.secondary, 13, FontWeight.w400, 1.4),

  /// 12 / Open Sans Regular — legendas e mensagens de validação.
  caption(EavesFont.secondary, 12, FontWeight.w400, 1.35),

  /// 16 / Manrope SemiBold — botões grandes.
  labelLarge(EavesFont.primary, 16, FontWeight.w600, 1.2),

  /// 14 / Manrope SemiBold — botões e rótulos.
  label(EavesFont.primary, 14, FontWeight.w600, 1.2),

  /// 11 / Manrope SemiBold — etiquetas pequenas.
  labelSmall(EavesFont.primary, 11, FontWeight.w600, 1.2);

  const EavesTextVariant(this.font, this.size, this.weight, this.height);

  /// Família.
  final EavesFont font;

  /// Tamanho em pontos lógicos.
  final double size;

  /// Peso.
  final FontWeight weight;

  /// Altura de linha relativa.
  final double height;

  /// Estilo resolvido (sem cor).
  TextStyle get style => TextStyle(
    fontFamily: font.family,
    package: 'eaves_design_system',
    fontSize: size,
    fontWeight: weight,
    height: height,
  );
}
