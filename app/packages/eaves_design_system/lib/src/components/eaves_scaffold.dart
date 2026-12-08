import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/components/eaves_app_bar.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';

/// Fundos permitidos para telas.
enum EavesBackground {
  /// Branco.
  surface(EavesColors.surface),

  /// Lilás (telas de autenticação).
  brandSoft(EavesColors.secondaryMin);

  const EavesBackground(this.color);

  /// Cor.
  final Color color;
}

/// Estrutura padrão de tela: fundo, barra superior, área segura, rolagem e
/// largura máxima de conteúdo no web.
class EavesScaffold extends StatelessWidget {
  /// Cria uma tela.
  const EavesScaffold({
    required this.body,
    this.title,
    this.actions = const <Widget>[],
    this.leading,
    this.background = EavesBackground.surface,
    this.scrollable = true,
    this.padded = true,
    this.bottom,
    this.bottomNavigationBar,
    this.centerContent = false,
    super.key,
  });

  /// Conteúdo.
  final Widget body;

  /// Título da barra superior (`null` esconde a barra).
  final String? title;

  /// Ações à direita da barra.
  final List<Widget> actions;

  /// Substitui o botão de voltar.
  final Widget? leading;

  /// Fundo.
  final EavesBackground background;

  /// Se o conteúdo rola.
  final bool scrollable;

  /// Aplica a margem padrão de 16 px.
  final bool padded;

  /// Área fixa no rodapé (ex.: botão de confirmar).
  final Widget? bottom;

  /// Barra de navegação inferior.
  final Widget? bottomNavigationBar;

  /// Centraliza verticalmente o conteúdo (telas curtas de autenticação).
  final bool centerContent;

  @override
  Widget build(BuildContext context) {
    Widget content = padded ? Padding(padding: const EdgeInsets.all(EavesSpacing.lg), child: body) : body;

    content = Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: EavesSizes.maxContentWidth),
        child: content,
      ),
    );

    if (scrollable) {
      // Captura o valor atual: o closure abaixo não pode ver a reatribuição de `content`.
      final scrollChild = centerContent ? Center(child: content) : content;
      content = LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: scrollChild,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: background.color,
      appBar: title == null ? null : EavesAppBar(title: title!, actions: actions, leading: leading),
      bottomNavigationBar: bottomNavigationBar,
      body: SafeArea(
        top: title == null,
        child: Column(
          children: <Widget>[
            Expanded(child: content),
            if (bottom != null)
              Align(
                alignment: Alignment.bottomCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: EavesSizes.maxContentWidth),
                  child: Padding(padding: const EdgeInsets.all(EavesSpacing.lg), child: bottom),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
