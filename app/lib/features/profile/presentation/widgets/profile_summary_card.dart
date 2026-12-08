import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';

/// Resumo do perfil: avatar, nome, e-mail e papel.
class ProfileSummaryCard extends StatelessWidget {
  /// Cria o card.
  const ProfileSummaryCard({required this.profile, super.key});

  /// Perfil.
  final UserProfile profile;

  static String _roleLabel(UserRole role) => switch (role) {
    UserRole.patient => 'Paciente',
    UserRole.lobby => 'Recepção',
    UserRole.trainee => 'Estagiário',
    UserRole.professor => 'Professor',
    UserRole.coordinator => 'Coordenação',
    UserRole.unknown => 'Usuário',
  };

  @override
  Widget build(BuildContext context) {
    return EavesCard(
      padding: EavesCardPadding.lg,
      child: Column(
        spacing: EavesSpacing.sm,
        children: <Widget>[
          EavesAvatar.initials(name: profile.fullName, seed: profile.id),
          EavesText(
            profile.fullName,
            variant: EavesTextVariant.headline,
            tone: EavesTextTone.inkStrong,
            align: TextAlign.center,
          ),
          EavesText(profile.email, variant: EavesTextVariant.label, tone: EavesTextTone.muted),
          EavesChip.tag(label: _roleLabel(profile.role), tone: EavesChipTone.brandSoft),
        ],
      ),
    );
  }
}
