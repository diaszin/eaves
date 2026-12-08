import 'package:flutter/widgets.dart';

import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';

/// Grade simples de [columns] colunas com espaçamento da escala; cada linha
/// tem a altura do maior item.
class EavesGrid extends StatelessWidget {
  /// Cria a grade.
  const EavesGrid({
    required this.children,
    this.columns = 2,
    this.spacing = EavesSpacing.sm,
    this.runSpacing = EavesSpacing.md,
    super.key,
  }) : assert(columns > 0, 'columns deve ser positivo');

  /// Itens.
  final List<Widget> children;

  /// Quantidade de colunas.
  final int columns;

  /// Espaço horizontal entre itens.
  final double spacing;

  /// Espaço vertical entre linhas.
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    final rows = <Widget>[];
    for (var start = 0; start < children.length; start += columns) {
      final cells = <Widget>[];
      for (var column = 0; column < columns; column++) {
        final index = start + column;
        cells.add(Expanded(child: index < children.length ? children[index] : const SizedBox.shrink()));
      }
      rows.add(
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: spacing, children: cells),
        ),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, spacing: runSpacing, children: rows);
  }
}
