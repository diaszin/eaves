import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';

/// Logotipo do Eaves.
class EavesLogo extends StatelessWidget {
  /// Cria o logotipo.
  const EavesLogo({this.size = EavesSizes.logo, super.key});

  /// Lado do logotipo.
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      package: 'eaves_design_system',
      width: size,
      height: size,
      semanticLabel: 'Eaves',
    );
  }
}
