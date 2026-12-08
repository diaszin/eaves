import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

import 'package:eaves_design_system/src/theme/eaves_tokens.dart';
import 'package:eaves_design_system/src/tokens/eaves_colors.dart';
import 'package:eaves_design_system/src/tokens/eaves_sizes.dart';
import 'package:eaves_design_system/src/tokens/eaves_spacing.dart';
import 'package:eaves_design_system/src/tokens/eaves_typography.dart';

/// Bottom sheets padronizados do Eaves.
final class EavesBottomSheet {
  const EavesBottomSheet._();

  /// Mostra [child] em um bottom sheet. Conclui quando ele é fechado.
  static Future<void> show(BuildContext context, {required Widget child}) {
    return showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      barrierColor: EavesColors.scrim,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(EavesSpacing.xl, 0, EavesSpacing.xl, EavesSpacing.xxl),
        child: child,
      ),
    );
  }

  /// Mostra o sheet de erro com [message] (ou uma mensagem genérica).
  static Future<void> showError(BuildContext context, {String? message}) =>
      show(context, child: EavesErrorSheet(message: message));

  /// Mostra o sheet de sucesso com [message].
  static Future<void> showSuccess(BuildContext context, {required String message}) =>
      show(context, child: EavesSuccessSheet(message: message));
}

/// Conteúdo do sheet de erro.
class EavesErrorSheet extends StatelessWidget {
  /// Cria o conteúdo do sheet de erro.
  const EavesErrorSheet({this.message, super.key});

  /// Mensagem genérica quando o servidor não informa uma.
  static const String fallbackMessage = 'Houve um erro interno no nosso servidor!';

  /// Mensagem.
  final String? message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.disabled_by_default, size: EavesSizes.iconXl, color: EavesColors.error),
          const SizedBox(height: EavesSpacing.lg),
          Text(
            'Infelizmente houve um erro',
            textAlign: TextAlign.center,
            style: EavesTextVariant.headline.style.copyWith(color: EavesColors.inkStrong, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: EavesSpacing.sm),
          Text(
            (message == null || message!.trim().isEmpty) ? fallbackMessage : message!,
            textAlign: TextAlign.center,
            style: EavesTextVariant.bodyLarge.style.copyWith(color: EavesColors.muted),
          ),
        ],
      ),
    );
  }
}

/// Conteúdo do sheet de sucesso (com animação Lottie).
class EavesSuccessSheet extends StatelessWidget {
  /// Cria o conteúdo do sheet de sucesso.
  const EavesSuccessSheet({required this.message, super.key});

  /// Mensagem.
  final String message;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox.square(
            dimension: 200,
            child: context.eavesReduceMotion
                ? const Icon(Icons.check_circle, size: 120, color: EavesColors.success)
                : Lottie.asset('assets/animations/success.json', package: 'eaves_design_system', repeat: false),
          ),
          Text(
            message,
            textAlign: TextAlign.center,
            style: EavesTextVariant.headline.style.copyWith(color: EavesColors.inkStrong, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: EavesSpacing.sm),
          Text(
            'Feito com sucesso!',
            textAlign: TextAlign.center,
            style: EavesTextVariant.bodyLarge.style.copyWith(color: EavesColors.muted),
          ),
        ],
      ),
    );
  }
}
