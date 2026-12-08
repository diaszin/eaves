import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_text_tone.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Texto do Eaves. Só aceita estilos da escala ([EavesTextVariant]) e tons
/// da paleta ([EavesTextTone]).
class EavesText extends StatelessWidget {
  /// Cria um texto com [variant] e [tone].
  const EavesText(
    this.data, {
    this.variant = EavesTextVariant.body,
    this.tone = EavesTextTone.ink,
    this.align,
    this.maxLines,
    this.strikethrough = false,
    this.uppercase = false,
    super.key,
  });

  /// Título de tela de autenticação (roxo da marca).
  const EavesText.display(this.data, {this.tone = EavesTextTone.brand, this.align, super.key})
    : variant = EavesTextVariant.display,
      maxLines = null,
      strikethrough = false,
      uppercase = false;

  /// Título de bloco.
  const EavesText.title(this.data, {this.tone = EavesTextTone.inkStrong, this.align, super.key})
    : variant = EavesTextVariant.title,
      maxLines = null,
      strikethrough = false,
      uppercase = false;

  /// Texto padrão.
  const EavesText.body(this.data, {this.tone = EavesTextTone.ink, this.align, this.maxLines, super.key})
    : variant = EavesTextVariant.body,
      strikethrough = false,
      uppercase = false;

  /// Legenda.
  const EavesText.caption(this.data, {this.tone = EavesTextTone.muted, this.align, this.maxLines, super.key})
    : variant = EavesTextVariant.caption,
      strikethrough = false,
      uppercase = false;

  /// Conteúdo.
  final String data;

  /// Estilo.
  final EavesTextVariant variant;

  /// Cor.
  final EavesTextTone tone;

  /// Alinhamento.
  final TextAlign? align;

  /// Máximo de linhas (com reticências).
  final int? maxLines;

  /// Riscado (ex.: consulta cancelada).
  final bool strikethrough;

  /// Caixa alta.
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    return Text(
      uppercase ? data.toUpperCase() : data,
      textAlign: align,
      maxLines: maxLines,
      overflow: maxLines == null ? null : TextOverflow.ellipsis,
      style: variant.style.copyWith(
        color: tone.color,
        decoration: strikethrough ? TextDecoration.lineThrough : null,
        decorationColor: tone.color,
      ),
    );
  }
}
