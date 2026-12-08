import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_pressable.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_radius.dart';
import 'package:eaves_design_system/src/tokens/eaves_shadows.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/utils/user_color_generator.dart';

/// Variantes de card.
enum EavesCardVariant {
  /// Branco, raio 24 — formulários sobre fundo lilás.
  form,

  /// Branco com sombra, raio 8.
  elevated,

  /// Branco com borda cinza, raio 8 — itens de lista.
  outlined,

  /// Contorno roxo grosso, raio 6 — destaques (questionário diário).
  highlighted,

  /// Fundo lilás, sem borda — blocos de apoio.
  tinted,

  /// Branco sem borda nem sombra.
  plain,
}

/// Espaçamento interno de um card.
enum EavesCardPadding {
  /// Sem espaçamento.
  none(0),

  /// 8 px.
  sm(EavesSpacing.sm),

  /// 16 px.
  md(EavesSpacing.lg),

  /// 20 px.
  lg(20);

  const EavesCardPadding(this.value);

  /// Valor.
  final double value;
}

/// Card do Eaves.
class EavesCard extends StatelessWidget {
  /// Cria um card.
  const EavesCard({
    required this.child,
    this.variant = EavesCardVariant.elevated,
    this.padding = EavesCardPadding.md,
    this.onPressed,
    this.semanticLabel,
    super.key,
  }) : bannerSeed = null,
       bannerHeight = 0;

  /// Card com faixa colorida no topo (cor derivada de [bannerSeed]).
  const EavesCard.banner({required this.child, required Object seed, this.onPressed, this.semanticLabel, super.key})
    : bannerSeed = seed,
      bannerHeight = 110,
      variant = EavesCardVariant.elevated,
      padding = EavesCardPadding.md;

  /// Conteúdo.
  final Widget child;

  /// Variante.
  final EavesCardVariant variant;

  /// Espaçamento interno.
  final EavesCardPadding padding;

  /// Ação ao tocar (opcional).
  final VoidCallback? onPressed;

  /// Rótulo para leitores de tela.
  final String? semanticLabel;

  /// Semente da cor da faixa.
  final Object? bannerSeed;

  /// Altura da faixa.
  final double bannerHeight;

  BoxDecoration get _decoration => switch (variant) {
    EavesCardVariant.form => BoxDecoration(color: EavesColors.surface, borderRadius: EavesRadius.all(EavesRadius.xl)),
    EavesCardVariant.elevated => BoxDecoration(
      color: EavesColors.surface,
      borderRadius: EavesRadius.all(bannerSeed == null ? EavesRadius.sm : EavesRadius.lg),
      boxShadow: EavesShadows.md,
    ),
    EavesCardVariant.outlined => BoxDecoration(
      color: EavesColors.surface,
      borderRadius: EavesRadius.all(EavesRadius.sm),
      border: Border.all(color: EavesColors.muted, width: 0.8),
    ),
    EavesCardVariant.highlighted => BoxDecoration(
      color: EavesColors.surface,
      borderRadius: EavesRadius.all(6),
      border: Border.all(color: EavesColors.secondaryMax, width: 2),
      boxShadow: EavesShadows.sm,
    ),
    EavesCardVariant.tinted => BoxDecoration(
      color: EavesColors.secondaryMin,
      borderRadius: EavesRadius.all(EavesRadius.sm),
    ),
    EavesCardVariant.plain => BoxDecoration(color: EavesColors.surface, borderRadius: EavesRadius.all(EavesRadius.sm)),
  };

  @override
  Widget build(BuildContext context) {
    final decoration = _decoration;
    Widget body = Padding(padding: EdgeInsets.all(padding.value), child: child);

    if (bannerSeed != null) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            height: bannerHeight,
            child: ColoredBox(color: UserColorGenerator.generate(bannerSeed!)),
          ),
          body,
        ],
      );
    }

    final card = Container(clipBehavior: Clip.antiAlias, decoration: decoration, child: body);

    if (onPressed == null) {
      return Semantics(container: true, label: semanticLabel, child: card);
    }
    return EavesPressable(
      preset: EavesPressablePreset.card,
      onPressed: onPressed,
      semanticLabel: semanticLabel,
      child: card,
    );
  }
}
