import 'package:flutter/widgets.dart';

import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';

/// Espaço fixo entre elementos de uma `Row`/`Column`, sempre da escala.
class EavesGap extends StatelessWidget {
  const EavesGap._(this.size, {super.key});

  /// 4 px.
  const EavesGap.xs({Key? key}) : this._(EavesSpacing.xs, key: key);

  /// 8 px.
  const EavesGap.sm({Key? key}) : this._(EavesSpacing.sm, key: key);

  /// 12 px.
  const EavesGap.md({Key? key}) : this._(EavesSpacing.md, key: key);

  /// 16 px.
  const EavesGap.lg({Key? key}) : this._(EavesSpacing.lg, key: key);

  /// 24 px.
  const EavesGap.xl({Key? key}) : this._(EavesSpacing.xl, key: key);

  /// 32 px.
  const EavesGap.xxl({Key? key}) : this._(EavesSpacing.xxl, key: key);

  /// Tamanho do espaço.
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(dimension: size);
}
