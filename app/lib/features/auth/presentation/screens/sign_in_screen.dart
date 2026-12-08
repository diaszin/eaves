import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_sign_in_outcome.dart';
import 'package:eaves/features/auth/presentation/providers/microsoft_sign_in_controller.dart';
import 'package:eaves/features/auth/presentation/providers/sign_in_controller.dart';
import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';

/// Tela de login.
class SignInScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref.read(signInControllerProvider.notifier).submit(email: _email.text, password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    // O redirecionamento após o login é feito pelo router ao observar a sessão.
    listenAction<void>(ref, signInControllerProvider, context);
    listenAction(
      ref,
      microsoftSignInControllerProvider,
      context,
      onSuccess: (outcome) {
        if (outcome is MicrosoftNeedsSignUp) {
          context.push(
            Uri(
              path: AppRoutes.signUp,
              queryParameters: <String, String>{'email': outcome.email, 'redirectByMicrosoftLogin': '1'},
            ).toString(),
          );
        }
      },
    );

    final signingIn = ref.watch(signInControllerProvider).isLoading;
    final microsoftLoading = ref.watch(microsoftSignInControllerProvider).isLoading;
    final busy = signingIn || microsoftLoading;

    return EavesScaffold(
      background: EavesBackground.brandSoft,
      centerContent: true,
      body: AutofillGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const EavesBrandHeader(
              title: 'Bem-vindo de volta',
              subtitle: 'Acesse sua conta e continue cuidando de você.',
            ),
            const EavesGap.lg(),
            EavesCard(
              variant: EavesCardVariant.form,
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
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      autofillHints: const <String>[AutofillHints.email],
                      validator: AuthValidators.email,
                    ),
                    EavesPasswordField(
                      label: 'Senha',
                      controller: _password,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _submit(),
                      validator: AuthValidators.password,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: EavesLink(
                        label: 'Esqueci minha senha',
                        onPressed: () => context.push(AppRoutes.forgotPassword),
                      ),
                    ),
                    EavesButton(
                      label: 'Entrar',
                      trailingIcon: Icons.arrow_forward,
                      loading: signingIn,
                      onPressed: busy ? null : _submit,
                    ),
                    const EavesDividerLabel('ou continue com'),
                    EavesButton.microsoft(
                      loading: microsoftLoading,
                      onPressed: busy ? null : () => ref.read(microsoftSignInControllerProvider.notifier).submit(),
                    ),
                  ],
                ),
              ),
            ),
            const EavesGap.lg(),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: EavesSpacing.xs,
              children: <Widget>[
                const EavesText('Ainda não tem uma conta?', tone: EavesTextTone.muted),
                EavesLink(label: 'Cadastre-se', emphasis: true, onPressed: () => context.push(AppRoutes.signUp)),
              ],
            ),
            const EavesGap.sm(),
            Center(
              child: EavesLink(
                label: 'Termos e Política de Privacidade',
                onPressed: () => context.push(AppRoutes.legalTerms),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
