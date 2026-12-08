import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_tokens.dart';
import 'package:eaves_design_system/src/tokens/eaves_motion.dart';

/// Coluna cujos primeiros itens entram com fade e deslocamento escalonado.
///
/// Só os [maxAnimated] primeiros itens animam, e só na primeira exibição.
class EavesStaggeredList extends StatefulWidget {
  /// Cria a lista.
  const EavesStaggeredList({required this.children, this.spacing = 8, this.maxAnimated = 6, super.key});

  /// Itens.
  final List<Widget> children;

  /// Espaço entre itens.
  final double spacing;

  /// Quantos itens animam.
  final int maxAnimated;

  @override
  State<EavesStaggeredList> createState() => _EavesStaggeredListState();
}

class _EavesStaggeredListState extends State<EavesStaggeredList> {
  bool _played = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) => _played = true);
  }

  @override
  Widget build(BuildContext context) {
    final animate = !_played && !context.eavesReduceMotion;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: widget.spacing,
      children: <Widget>[
        for (var index = 0; index < widget.children.length; index++)
          if (animate && index < widget.maxAnimated)
            widget.children[index]
                .animate(delay: EavesMotion.stagger * index)
                .fadeIn(duration: EavesMotion.entrance)
                .moveY(begin: 10, end: 0, duration: EavesMotion.entrance, curve: EavesMotion.standard)
          else
            widget.children[index],
      ],
    );
  }
}
