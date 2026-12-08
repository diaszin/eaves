import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Variantes de botão.
enum EavesButtonVariant {
  /// Ação principal (azul claro, texto branco).
  primary(EavesColors.primaryMin, EavesColors.onColor, null, filled: true),

  /// Ação principal forte (azul escuro).
  strong(EavesColors.primaryMax, EavesColors.onColor, null, filled: true),

  /// Ação secundária (contorno roxo), ex.: "Voltar".
  secondary(EavesColors.surface, EavesColors.secondaryMax, EavesColors.secondaryMax),

  /// Neutro (contorno cinza), ex.: login social.
  neutral(EavesColors.surface, EavesColors.ink, EavesColors.border),

  /// Confirmação concluída (verde).
  success(EavesColors.success, EavesColors.onColor, null, filled: true),

  /// Ação destrutiva (vermelho).
  danger(EavesColors.danger, EavesColors.onColor, null, filled: true),

  /// Ação destrutiva discreta (contorno vermelho).
  dangerOutline(EavesColors.surface, EavesColors.danger, EavesColors.danger),

  /// Botão textual (link).
  text(EavesColors.transparent, EavesColors.primaryMax, null);

  const EavesButtonVariant(this.background, this.foreground, this.border, {this.filled = false});

  /// Fundo.
  final Color background;

  /// Texto e ícones.
  final Color foreground;

  /// Borda (opcional).
  final Color? border;

  /// Se é preenchido (fica cinza quando desabilitado).
  final bool filled;
}

/// Tamanhos de botão.
enum EavesButtonSize {
  /// Compacto (36 px), para ações dentro de cards.
  sm(36, EavesTextVariant.label, EavesSpacing.md),

  /// Médio (40 px).
  md(EavesSizes.buttonMd, EavesTextVariant.label, EavesSpacing.lg),

  /// Grande (mínimo 48 px).
  lg(EavesSizes.buttonLg, EavesTextVariant.labelLarge, EavesSpacing.lg);

  const EavesButtonSize(this.height, this.textVariant, this.horizontalPadding);

  /// Altura mínima.
  final double height;

  /// Estilo do rótulo.
  final EavesTextVariant textVariant;

  /// Espaçamento lateral.
  final double horizontalPadding;
}

/// Botão do Eaves.
class EavesButton extends StatelessWidget {
  /// Cria um botão.
  const EavesButton({
    required this.label,
    required this.onPressed,
    this.variant = EavesButtonVariant.primary,
    this.size = EavesButtonSize.lg,
    this.leadingIcon,
    this.trailingIcon,
    this.loading = false,
    this.expand = true,
    this.semanticLabel,
    super.key,
  }) : _leading = null;

  /// Botão "Continuar com Microsoft".
  const EavesButton.microsoft({required this.onPressed, this.loading = false, super.key})
    : label = 'Continuar com Microsoft',
      variant = EavesButtonVariant.neutral,
      size = EavesButtonSize.lg,
      leadingIcon = null,
      trailingIcon = null,
      expand = true,
      semanticLabel = 'Continuar com Microsoft',
      _leading = const FaIcon(FontAwesomeIcons.microsoft, color: EavesColors.microsoftRed, size: 18);

  /// Rótulo.
  final String label;

  /// Ação; `null` desabilita.
  final VoidCallback? onPressed;

  /// Variante visual.
  final EavesButtonVariant variant;

  /// Tamanho.
  final EavesButtonSize size;

  /// Ícone antes do rótulo.
  final IconData? leadingIcon;

  /// Ícone depois do rótulo.
  final IconData? trailingIcon;

  /// Mostra um indicador de progresso e desabilita o toque.
  final bool loading;

  /// Ocupa toda a largura disponível.
  final bool expand;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  final Widget? _leading;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !loading;
    final disabledFilled = variant.filled && (onPressed == null || loading);
    final background = disabledFilled ? EavesColors.disabled : variant.background;
    final foreground = variant.foreground;

    final Widget content;
    if (loading) {
      content = SizedBox.square(
        dimension: EavesSizes.iconMd,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: variant.filled ? EavesColors.onColor : EavesColors.muted,
        ),
      );
    } else {
      content = Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          if (_leading != null) ...<Widget>[_leading, const SizedBox(width: EavesSpacing.md)],
          if (leadingIcon != null) ...<Widget>[
            Icon(leadingIcon, size: EavesSizes.iconMd, color: foreground),
            const SizedBox(width: EavesSpacing.xs),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: size.textVariant.style.copyWith(color: foreground),
            ),
          ),
          if (trailingIcon != null) ...<Widget>[
            const SizedBox(width: EavesSpacing.xs),
            Icon(trailingIcon, size: EavesSizes.iconSm, color: foreground),
          ],
        ],
      );
    }

    return EavesPressable(
      onPressed: enabled ? onPressed : null,
      semanticLabel: semanticLabel ?? label,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: BoxConstraints(minHeight: size.height, minWidth: expand ? double.infinity : 0),
        padding: EdgeInsets.symmetric(horizontal: size.horizontalPadding),
        alignment: expand ? Alignment.center : null,
        decoration: BoxDecoration(
          color: background,
          borderRadius: EavesRadius.all(EavesRadius.md),
          border: variant.border == null ? null : Border.all(color: variant.border!),
        ),
        child: expand ? content : Center(widthFactor: 1, child: content),
      ),
    );
  }
}
