import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_text_tone.dart';
import 'package:eaves_design_system/src/theme/eaves_tokens.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Texto que alterna entre frases com fade.
class EavesRotatingText extends StatefulWidget {
  /// Cria o texto rotativo.
  const EavesRotatingText({
    required this.texts,
    this.interval = const Duration(seconds: 4),
    this.variant = EavesTextVariant.caption,
    this.tone = EavesTextTone.muted,
    super.key,
  });

  /// Frases.
  final List<String> texts;

  /// Intervalo entre trocas.
  final Duration interval;

  /// Estilo.
  final EavesTextVariant variant;

  /// Cor.
  final EavesTextTone tone;

  @override
  State<EavesRotatingText> createState() => _EavesRotatingTextState();
}

class _EavesRotatingTextState extends State<EavesRotatingText> {
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.interval, (_) {
      if (mounted) setState(() => _index = (_index + 1) % widget.texts.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.texts.isEmpty ? '' : widget.texts[_index];
    return AnimatedSwitcher(
      duration: context.eavesReduceMotion ? Duration.zero : EavesMotion.crossFade,
      layoutBuilder: (current, previous) =>
          Stack(alignment: Alignment.centerLeft, children: <Widget>[...previous, ?current]),
      child: Text(
        text,
        key: ValueKey<int>(_index),
        style: widget.variant.style.copyWith(color: widget.tone.color),
      ),
    );
  }
}
