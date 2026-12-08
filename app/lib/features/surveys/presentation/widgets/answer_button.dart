import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

/// Alternativa de resposta do PHQ.
class AnswerButton extends StatelessWidget {
  /// Cria o botão.
  const AnswerButton({required this.label, required this.onPressed, this.loading = false, super.key});

  /// Texto da alternativa.
  final String label;

  /// Toque (nulo enquanto outra resposta é processada).
  final VoidCallback? onPressed;

  /// Se esta alternativa está sendo processada.
  final bool loading;

  @override
  Widget build(BuildContext context) =>
      EavesButton(label: label, variant: EavesButtonVariant.neutral, loading: loading, onPressed: onPressed);
}
