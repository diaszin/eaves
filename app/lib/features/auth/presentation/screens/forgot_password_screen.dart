import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/auth/presentation/providers/forgot_password_controller.dart';
import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';

/// Tela "Esqueceu sua senha?".
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref.read(forgotPasswordControllerProvider.notifier).submit(_email.text);
  }

  @override
  Widget build(BuildContext context) {
    listenAction(
      ref,
      forgotPasswordControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Enviamos o link para o seu e-mail.');
        if (context.mounted) context.go(AppRoutes.signIn);
      },
    );
    final loading = ref.watch(forgotPasswordControllerProvider).isLoading;

    return EavesScaffold(
      background: EavesBackground.brandSoft,
      centerContent: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const EavesBrandHeader(
            title: 'Esqueceu sua senha?',
            subtitle: 'Informe seu e-mail e enviaremos um link para criar uma nova senha.',
          ),
          const EavesGap.xl(),
          EavesCard(
            variant: EavesCardVariant.form,
            padding: EavesCardPadding.lg,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: EavesSpacing.lg,
                children: <Widget>[
                  EavesTextField(
                    label: 'E-mail',
                    controller: _email,
                    hint: 'seuemail@exemplo.com',
                    leadingIcon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    autocorrect: false,
                    autofillHints: const <String>[AutofillHints.email],
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _submit(),
                    validator: AuthValidators.email,
                  ),
                  EavesButton(
                    label: 'Enviar link',
                    trailingIcon: Icons.arrow_forward,
                    loading: loading,
                    onPressed: _submit,
                  ),
                  Center(
                    child: EavesLink(label: 'Voltar para o login', onPressed: () => context.go(AppRoutes.signIn)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
