import 'package:eaves_design_system/eaves_design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/domain/entities/profile_update.dart';
import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/domain/value_objects/email.dart';
import 'package:eaves/features/profile/presentation/providers/profile_providers.dart';

/// "Alterar Dados".
class EditProfileScreen extends ConsumerWidget {
  /// Cria a tela.
  const EditProfileScreen({super.key});

  static const String _title = 'Alterar Dados';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(profileProvider);
    return switch (profile) {
      AsyncData(:final value) => _EditProfileForm(profile: value),
      AsyncError(:final error) => EavesScaffold(
        title: _title,
        body: EavesEmptyState.error(
          message: failureMessageOf(error) ?? 'Não foi possível carregar os dados do perfil.',
          onRetry: () => ref.invalidate(profileProvider),
        ),
      ),
      _ => const EavesScaffold(
        title: _title,
        body: EavesLoading(label: 'Carregando perfil...'),
      ),
    };
  }
}

class _EditProfileForm extends ConsumerStatefulWidget {
  const _EditProfileForm({required this.profile});

  final UserProfile profile;

  @override
  ConsumerState<_EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<_EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.profile.email);
  late final _fullName = TextEditingController(text: widget.profile.fullName);
  late final _phone = TextEditingController(text: EavesMask.phone.format(widget.profile.emergencyPhone ?? ''));
  late final _cep = TextEditingController(text: EavesMask.cep.format(widget.profile.cep ?? ''));

  @override
  void dispose() {
    _email.dispose();
    _fullName.dispose();
    _phone.dispose();
    _cep.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final phone = EavesMask.unmask(_phone.text);
    final cep = EavesMask.unmask(_cep.text);
    ref
        .read(updateProfileControllerProvider.notifier)
        .submit(
          ProfileUpdate(
            email: _email.text.trim(),
            fullName: _fullName.text.trim(),
            birthDate: widget.profile.birthDate,
            incomeBracket: widget.profile.incomeBracket,
            emergencyPhone: phone.isEmpty ? null : phone,
            cep: cep.isEmpty ? null : cep,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    listenAction<void>(
      ref,
      updateProfileControllerProvider,
      context,
      onSuccess: (_) async {
        await EavesBottomSheet.showSuccess(context, message: 'Dados alterados');
        if (context.mounted) context.pop();
      },
    );
    final saving = ref.watch(updateProfileControllerProvider).isLoading;

    return EavesScaffold(
      title: EditProfileScreen._title,
      scrollable: true,
      body: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: EavesSpacing.lg,
          children: <Widget>[
            const EavesBrandHeader(title: 'Altere seus dados'),
            EavesTextField(
              label: 'E-mail',
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              autocorrect: false,
              autofillHints: const <String>[AutofillHints.email],
              textInputAction: TextInputAction.next,
              validator: (value) {
                final email = value ?? '';
                if (email.trim().isEmpty) return 'E-mail é obrigatório';
                return Email.isValid(email) ? null : 'E-mail inválido';
              },
            ),
            EavesTextField(
              label: 'Nome completo',
              controller: _fullName,
              textCapitalization: TextCapitalization.words,
              autofillHints: const <String>[AutofillHints.name],
              textInputAction: TextInputAction.next,
              validator: (value) => (value ?? '').trim().isEmpty ? 'Nome completo é obrigatório' : null,
            ),
            EavesMaskedField(
              label: 'Telefone de emergência',
              mask: EavesMask.phone,
              controller: _phone,
              hint: '(00) 11234-1234',
              textInputAction: TextInputAction.next,
            ),
            EavesMaskedField(
              label: 'CEP',
              mask: EavesMask.cep,
              controller: _cep,
              hint: 'XXXXX-XXX',
              textInputAction: TextInputAction.done,
            ),
            EavesButton(label: 'Salvar', variant: EavesButtonVariant.strong, loading: saving, onPressed: _submit),
          ],
        ),
      ),
    );
  }
}
