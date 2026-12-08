import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';

import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';
import 'package:eaves/features/auth/presentation/widgets/sign_up_draft.dart';

/// Etapa 3 do cadastro: acesso.
class CredentialsStepForm extends StatefulWidget {
  /// Cria a etapa.
  const CredentialsStepForm({
    required this.draft,
    required this.onSubmit,
    required this.onBack,
    required this.submitting,
    this.lockedEmail = false,
    super.key,
  });

  /// Rascunho.
  final SignUpDraft draft;

  /// Criar a conta.
  final VoidCallback onSubmit;

  /// Voltar.
  final VoidCallback onBack;

  /// Se o envio está em andamento.
  final bool submitting;

  /// Bloqueia o e-mail (vindo do login Microsoft).
  final bool lockedEmail;

  @override
  State<CredentialsStepForm> createState() => _CredentialsStepFormState();
}

class _CredentialsStepFormState extends State<CredentialsStepForm> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) widget.onSubmit();
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    return AutofillGroup(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: EavesSpacing.lg,
          children: <Widget>[
            EavesTextField(
              label: 'E-mail',
              controller: draft.email,
              enabled: !widget.lockedEmail,
              hint: 'seuemail@exemplo.com',
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              autofillHints: const <String>[AutofillHints.email],
              textInputAction: TextInputAction.next,
              validator: AuthValidators.email,
            ),
            EavesPasswordField(
              label: 'Senha',
              controller: draft.password,
              isNewPassword: true,
              showLeadingIcon: false,
              textInputAction: TextInputAction.next,
              validator: AuthValidators.password,
            ),
            EavesPasswordField(
              label: 'Confirme sua senha',
              controller: draft.confirmPassword,
              isNewPassword: true,
              showLeadingIcon: false,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              validator: (value) => AuthValidators.confirmation(value, draft.password.text),
            ),
            EavesButton(
              label: 'Voltar',
              variant: EavesButtonVariant.secondary,
              onPressed: widget.submitting ? null : widget.onBack,
            ),
            EavesButton(label: 'Criar minha conta', loading: widget.submitting, onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
