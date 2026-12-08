import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';
import 'package:eaves/features/auth/presentation/providers/sign_up_controller.dart';
import 'package:eaves/features/auth/presentation/widgets/communication_step_form.dart';
import 'package:eaves/features/auth/presentation/widgets/credentials_step_form.dart';
import 'package:eaves/features/auth/presentation/widgets/personal_step_form.dart';
import 'package:eaves/features/auth/presentation/widgets/sign_up_draft.dart';

/// Cadastro em três etapas.
class SignUpScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const SignUpScreen({this.email, this.redirectedByMicrosoft = false, super.key});

  /// E-mail pré-preenchido (login Microsoft sem cadastro).
  final String? email;

  /// Se veio do login Microsoft.
  final bool redirectedByMicrosoft;

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  static const List<String> _stepLabels = <String>['Dados pessoais', 'Contato', 'Acesso'];

  late final SignUpDraft _draft = SignUpDraft(email: widget.email);
  int _step = 1;

  bool get _lockedEmail => widget.redirectedByMicrosoft && (widget.email?.isNotEmpty ?? false);

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  void _submit() {
    ref
        .read(signUpControllerProvider.notifier)
        .submit(
          SignUpData(
            fullName: _draft.fullName.text,
            email: _draft.email.text,
            password: _draft.password.text,
            birthDate: _draft.birthDate!,
            document: EavesMask.unmask(_draft.document.text),
            race: _draft.race,
            incomeBracket: _draft.incomeBracket,
            emergencyPhone: EavesMask.unmask(_draft.emergencyPhone.text),
            cep: EavesMask.unmask(_draft.cep.text),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    listenAction(
      ref,
      signUpControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Sua conta foi criada com sucesso.');
        if (context.mounted) context.go(AppRoutes.signIn);
      },
    );
    final submitting = ref.watch(signUpControllerProvider).isLoading;
    final today = ref.watch(clockProvider)();

    final Widget step = switch (_step) {
      1 => PersonalStepForm(draft: _draft, today: today, onNext: () => setState(() => _step = 2)),
      2 => CommunicationStepForm(
        draft: _draft,
        onBack: () => setState(() => _step = 1),
        onNext: () => setState(() => _step = 3),
      ),
      _ => CredentialsStepForm(
        draft: _draft,
        lockedEmail: _lockedEmail,
        submitting: submitting,
        onBack: () => setState(() => _step = 2),
        onSubmit: _submit,
      ),
    };

    return EavesScaffold(
      background: EavesBackground.brandSoft,
      centerContent: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const EavesBrandHeader(
            title: 'Crie sua conta',
            subtitle: 'Leva menos de 1 minuto para dar o primeiro passo.',
          ),
          if (widget.redirectedByMicrosoft) ...<Widget>[
            const EavesGap.md(),
            const EavesCard(
              variant: EavesCardVariant.tinted,
              child: EavesText(
                'Você ainda não possui uma conta. Realize o cadastro antes de fazer o login.',
                align: TextAlign.center,
              ),
            ),
          ],
          const EavesGap.lg(),
          EavesCard(
            variant: EavesCardVariant.form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                EavesStepper(current: _step, total: _stepLabels.length, labels: _stepLabels),
                const EavesGap.lg(),
                step,
              ],
            ),
          ),
          const EavesGap.lg(),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: EavesSpacing.xs,
            children: <Widget>[
              const EavesText('Já tem uma conta?', tone: EavesTextTone.muted),
              EavesLink(label: 'Faça login', emphasis: true, onPressed: () => context.go(AppRoutes.signIn)),
            ],
          ),
        ],
      ),
    );
  }
}
