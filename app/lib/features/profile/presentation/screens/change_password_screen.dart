import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/domain/value_objects/password.dart';
import 'package:eaves/features/profile/presentation/providers/profile_providers.dart';

/// "Mudar minha senha".
class ChangePasswordScreen extends ConsumerStatefulWidget {
  /// Cria a tela.
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _old = TextEditingController();
  final _oldConfirmation = TextEditingController();
  final _new = TextEditingController();

  @override
  void dispose() {
    _old.dispose();
    _oldConfirmation.dispose();
    _new.dispose();
    super.dispose();
  }

  static String? _password(String? value, String label) {
    if (value == null || value.isEmpty) return '$label é obrigatória';
    return Password.hasMinLength(value) ? null : 'A senha deve ter no mínimo ${Password.minLength} caracteres';
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    ref.read(changePasswordControllerProvider.notifier).submit(oldPassword: _old.text, newPassword: _new.text);
  }

  @override
  Widget build(BuildContext context) {
    listenAction<void>(
      ref,
      changePasswordControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Senha alterada com sucesso!');
        if (context.mounted) context.pop();
      },
    );
    final saving = ref.watch(changePasswordControllerProvider).isLoading;

    return EavesScaffold(
      title: 'Mudar minha senha',
      scrollable: true,
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: EavesSpacing.lg,
          children: <Widget>[
            const EavesBrandHeader(title: 'Altere sua senha'),
            EavesPasswordField(
              label: 'Senha antiga',
              controller: _old,
              textInputAction: TextInputAction.next,
              validator: (value) => _password(value, 'A senha antiga'),
            ),
            EavesPasswordField(
              label: 'Confirme a senha antiga',
              controller: _oldConfirmation,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.isEmpty) return 'Confirme a senha antiga';
                if (value != _old.text) return 'As senhas antigas não coincidem';
                return null;
              },
            ),
            EavesPasswordField(
              label: 'Nova senha',
              controller: _new,
              isNewPassword: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              validator: (value) => _password(value, 'A nova senha'),
            ),
            EavesButton(
              label: 'Alterar senha',
              variant: EavesButtonVariant.strong,
              loading: saving,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
