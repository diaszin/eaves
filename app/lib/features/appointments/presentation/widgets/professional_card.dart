import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/features/appointments/domain/entities/professional.dart';

/// Card do profissional com faixa colorida e iniciais. Compartilha um hero
/// com a tela de agendamento.
class ProfessionalCard extends StatelessWidget {
  /// Cria o card.
  const ProfessionalCard({required this.professional, this.onPressed, super.key});

  /// Profissional.
  final Professional professional;

  /// Toque (ausente na tela de agendamento).
  final VoidCallback? onPressed;

  /// Tag do hero de um profissional.
  static String heroTag(int id) => 'professional-card-$id';

  @override
  Widget build(BuildContext context) {
    final name = professional.fullName.trim().isEmpty ? 'Profissional' : professional.fullName;
    return EavesHero(
      tag: heroTag(professional.id),
      child: EavesCard.banner(
        seed: professional.id,
        onPressed: onPressed,
        semanticLabel: onPressed == null ? null : 'Agendar com $name',
        child: Row(
          spacing: EavesSpacing.md,
          children: <Widget>[
            EavesAvatar.initials(name: name, seed: professional.id),
            Expanded(child: EavesText(name, variant: EavesTextVariant.title, maxLines: 2)),
          ],
        ),
      ),
    );
  }
}
