import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_tokens.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';

/// Intensidade do feedback ao pressionar.
enum EavesPressablePreset {
  /// Botões.
  button(scale: 0.97, opacity: 0.9),

  /// Cards.
  card(scale: 0.985, opacity: 0.92),

  /// Ícones.
  icon(scale: 0.9, opacity: 0.85);

  const EavesPressablePreset({required this.scale, required this.opacity});

  /// Escala quando pressionado.
  final double scale;

  /// Opacidade quando pressionado.
  final double opacity;
}

/// Elemento tocável com a microinteração padrão do Eaves.
///
/// Reduz levemente de escala ao pressionar, volta suavemente ao soltar, reage
/// ao hover no web e suaviza o estado desabilitado. Com "reduzir movimento"
/// ativo, usa só opacidade. Porte de `pressable-scale.tsx`.
class EavesPressable extends StatefulWidget {
  /// Cria um elemento tocável.
  const EavesPressable({
    required this.child,
    required this.onPressed,
    this.preset = EavesPressablePreset.button,
    this.semanticLabel,
    this.isButton = true,
    this.selected,
    super.key,
  });

  /// Conteúdo.
  final Widget child;

  /// Ação; `null` desabilita.
  final VoidCallback? onPressed;

  /// Intensidade do feedback.
  final EavesPressablePreset preset;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  /// Se deve ser anunciado como botão.
  final bool isButton;

  /// Estado de seleção para leitores de tela.
  final bool? selected;

  @override
  State<EavesPressable> createState() => _EavesPressableState();
}

class _EavesPressableState extends State<EavesPressable> {
  static const double _hoverOpacity = 0.95;
  static const double _disabledOpacity = 0.7;
  static const double _reducedMotionPressedOpacity = 0.7;

  bool _pressed = false;
  bool _hovered = false;

  bool get _enabled => widget.onPressed != null;

  void _setPressed(bool value) {
    if (_pressed != value && mounted) setState(() => _pressed = value);
  }

  void _setHovered(bool value) {
    if (_hovered != value && mounted) setState(() => _hovered = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = context.eavesReduceMotion;
    final pressed = _enabled && _pressed;
    final hovered = _enabled && _hovered;

    final pressedOpacity = reduceMotion ? _reducedMotionPressedOpacity : widget.preset.opacity;
    var opacity = 1.0;
    if (hovered) opacity -= 1 - _hoverOpacity;
    if (pressed) opacity -= 1 - pressedOpacity;
    if (!_enabled) opacity *= _disabledOpacity;

    final scale = reduceMotion || !pressed ? 1.0 : widget.preset.scale;

    return Semantics(
      button: widget.isButton,
      enabled: _enabled,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _enabled,
        mouseCursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onShowHoverHighlight: _setHovered,
        actions: <Type, Action<Intent>>{
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onPressed?.call();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onPressed,
          onTapDown: _enabled ? (_) => _setPressed(true) : null,
          onTapUp: _enabled ? (_) => _setPressed(false) : null,
          onTapCancel: _enabled ? () => _setPressed(false) : null,
          child: AnimatedOpacity(
            opacity: opacity,
            duration: pressed ? EavesMotion.pressIn : EavesMotion.state,
            child: AnimatedScale(
              scale: scale,
              duration: pressed ? EavesMotion.pressIn : EavesMotion.state,
              curve: pressed ? EavesMotion.standard : EavesMotion.release,
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}
