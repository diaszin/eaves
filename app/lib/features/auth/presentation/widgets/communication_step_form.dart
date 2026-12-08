import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';
import 'package:eaves/features/auth/presentation/widgets/sign_up_draft.dart';

/// Etapa 2 do cadastro: contato.
class CommunicationStepForm extends StatefulWidget {
  /// Cria a etapa.
  const CommunicationStepForm({required this.draft, required this.onNext, required this.onBack, super.key});

  /// Rascunho.
  final SignUpDraft draft;

  /// Avançar.
  final VoidCallback onNext;

  /// Voltar.
  final VoidCallback onBack;

  @override
  State<CommunicationStepForm> createState() => _CommunicationStepFormState();
}

class _CommunicationStepFormState extends State<CommunicationStepForm> {
  final _formKey = GlobalKey<FormState>();

  void _next() {
    if (_formKey.currentState?.validate() ?? false) widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: EavesSpacing.lg,
        children: <Widget>[
          EavesMaskedField(
            label: 'Contato de emergência',
            mask: EavesMask.phone,
            controller: widget.draft.emergencyPhone,
            hint: '(00) 91234-1234',
            textInputAction: TextInputAction.next,
            validator: (value) => AuthValidators.required(value, 'O número de contato é obrigatório'),
          ),
          EavesMaskedField(
            label: 'CEP',
            mask: EavesMask.cep,
            controller: widget.draft.cep,
            hint: '00000-000',
            textInputAction: TextInputAction.done,
            validator: (value) => AuthValidators.required(value, 'O CEP é obrigatório'),
          ),
          EavesButton(label: 'Voltar', variant: EavesButtonVariant.secondary, onPressed: widget.onBack),
          EavesButton(label: 'Avançar', onPressed: _next),
        ],
      ),
    );
  }
}
