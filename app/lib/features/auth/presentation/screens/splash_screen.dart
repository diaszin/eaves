import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

/// Exibida enquanto a sessão salva é restaurada.
class SplashScreen extends StatelessWidget {
  /// Cria a tela.
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EavesScaffold(
      background: EavesBackground.brandSoft,
      centerContent: true,
      scrollable: true,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: EavesSpacing.xl,
        children: <Widget>[EavesLogo(), EavesLoading()],
      ),
    );
  }
}
