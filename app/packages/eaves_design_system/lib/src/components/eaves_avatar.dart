import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';
import 'package:eaves_design_system/src/utils/user_color_generator.dart';

/// Tons de avatar com ícone.
enum EavesAvatarTone {
  /// Azul claro com ícone azul escuro.
  info(EavesColors.infoSoft, EavesColors.primaryMax),

  /// Lilás com ícone roxo.
  brand(EavesColors.secondaryMin, EavesColors.secondaryMax);

  const EavesAvatarTone(this.background, this.foreground);

  /// Fundo.
  final Color background;

  /// Ícone.
  final Color foreground;
}

/// Avatar circular com iniciais ou ícone.
class EavesAvatar extends StatelessWidget {
  /// Avatar com as iniciais de [name] e cor derivada de [seed].
  const EavesAvatar.initials({required String this.name, required Object this.seed, this.size = 52, super.key})
    : icon = null,
      tone = EavesAvatarTone.info;

  /// Avatar com ícone.
  const EavesAvatar.icon({required IconData this.icon, this.tone = EavesAvatarTone.info, this.size = 40, super.key})
    : name = null,
      seed = null;

  /// Nome (iniciais).
  final String? name;

  /// Semente da cor.
  final Object? seed;

  /// Ícone.
  final IconData? icon;

  /// Tom (ícone).
  final EavesAvatarTone tone;

  /// Diâmetro.
  final double size;

  /// Iniciais do primeiro e do segundo nome, em caixa alta.
  static String initialsOf(String fullName) {
    final parts = fullName.trim().split(RegExp(r'\s+')).where((part) => part.isNotEmpty).toList();
    if (parts.isEmpty) return '';
    final first = parts.first[0].toUpperCase();
    final second = parts.length > 1 ? parts[1][0].toUpperCase() : '';
    return '$first$second';
  }

  @override
  Widget build(BuildContext context) {
    final isInitials = name != null;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isInitials ? UserColorGenerator.generate(seed!) : tone.background,
        ),
        child: isInitials
            ? Text(
                initialsOf(name!),
                style: EavesTextVariant.subtitle.style.copyWith(
                  color: EavesColors.onColor,
                  fontSize: size * 0.35,
                  fontWeight: FontWeight.w700,
                ),
              )
            : Icon(icon, color: tone.foreground, size: size * 0.6),
      ),
    );
  }
}
