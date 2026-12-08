import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/core/router/app_routes.dart';
import 'package:eaves/features/auth/presentation/providers/reset_password_controller.dart';
import 'package:eaves/features/auth/presentation/validators/auth_validators.dart';

/// Tela de redefinição de senha (aberta pelo link do e-mail).
class ResetPasswordScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const ResetPasswordScreen({required this.token, super.key});

  /// Token do link (`?token=`).
  final String? token;

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  void _submit() {
    final token = widget.token;
    if (token == null || !(_formKey.currentState?.validate() ?? false)) return;
    ref.read(resetPasswordControllerProvider.notifier).submit(token: token, password: _password.text);
  }

  @override
  Widget build(BuildContext context) {
    listenAction(
      ref,
      resetPasswordControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Sua senha foi redefinida com sucesso.');
        if (context.mounted) context.go(AppRoutes.signIn);
      },
    );
    final loading = ref.watch(resetPasswordControllerProvider).isLoading;
    final hasToken = widget.token != null && widget.token!.isNotEmpty;

    return EavesScaffold(
      background: EavesBackground.brandSoft,
      centerContent: true,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const EavesBrandHeader(
            title: 'Crie uma nova senha',
            subtitle: 'Escolha uma senha com pelo menos 8 caracteres.',
          ),
          const EavesGap.xl(),
          EavesCard(
            variant: EavesCardVariant.form,
            padding: EavesCardPadding.lg,
            child: hasToken
                ? Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: EavesSpacing.lg,
                      children: <Widget>[
                        EavesPasswordField(
                          label: 'Nova senha',
                          controller: _password,
                          isNewPassword: true,
                          textInputAction: TextInputAction.next,
                          validator: AuthValidators.password,
                        ),
                        EavesPasswordField(
                          label: 'Confirme a nova senha',
                          controller: _confirmation,
                          isNewPassword: true,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _submit(),
                          validator: (value) => AuthValidators.confirmation(value, _password.text),
                        ),
                        EavesButton(
                          label: 'Redefinir senha',
                          trailingIcon: Icons.arrow_forward,
                          loading: loading,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  )
                : Column(
                    spacing: EavesSpacing.lg,
                    children: <Widget>[
                      const EavesText(
                        'Este link de redefinição é inválido ou está incompleto.',
                        align: TextAlign.center,
                      ),
                      EavesLink(label: 'Solicitar outro link', onPressed: () => context.go(AppRoutes.forgotPassword)),
                    ],
                  ),
          ),
          const EavesGap.xl(),
          Center(
            child: EavesLink(label: 'Voltar para o login', onPressed: () => context.go(AppRoutes.signIn)),
          ),
        ],
      ),
    );
  }
}
