import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

/// "Olá, {nome}!" com frases motivacionais alternadas.
class GreetingHeader extends StatelessWidget {
  /// Cria o cabeçalho.
  const GreetingHeader({required this.firstName, super.key});

  /// Primeiro nome do usuário.
  final String firstName;

  /// Frases exibidas em rodízio.
  static const List<String> motivationalTexts = <String>[
    'Você é capaz de superar os desafios de hoje.',
    'Cada pequeno passo também é progresso.',
    'Cuide de você: seu bem-estar importa.',
    'Acredite no caminho que está construindo.',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: EavesSpacing.xs,
      children: <Widget>[
        EavesText(
          firstName.isEmpty ? 'Olá!' : 'Olá, $firstName!',
          variant: EavesTextVariant.greeting,
          tone: EavesTextTone.inkStrong,
        ),
        const EavesRotatingText(texts: motivationalTexts, variant: EavesTextVariant.caption, tone: EavesTextTone.muted),
      ],
    );
  }
}
