import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

/// Cabeçalho do diário com o convite para escrever.
class JournalIntro extends StatelessWidget {
  /// Cria o cabeçalho.
  const JournalIntro({required this.onWrite, super.key});

  /// Abre a criação de uma memória.
  final VoidCallback onWrite;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: EavesSpacing.md,
      children: <Widget>[
        const EavesAvatar.icon(icon: Icons.psychology_outlined, tone: EavesAvatarTone.brand, size: 56),
        const EavesText(
          'Seus pensamentos estão sempre seguros aqui',
          variant: EavesTextVariant.subtitle,
          tone: EavesTextTone.inkStrong,
          align: TextAlign.center,
        ),
        const EavesText(
          'Nenhuma informação é compartilhada. Este espaço pertence unicamente a você.',
          variant: EavesTextVariant.bodySmall,
          tone: EavesTextTone.muted,
          align: TextAlign.center,
        ),
        EavesButton(label: 'Escrever uma nova memória', leadingIcon: Icons.add, onPressed: onWrite),
      ],
    );
  }
}
