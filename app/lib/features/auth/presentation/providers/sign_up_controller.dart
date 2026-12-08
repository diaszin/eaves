import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/domain/entities/sign_up_data.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';

/// Envio do cadastro.
class SignUpController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Cria a conta.
  Future<void> submit(SignUpData data) async {
    state = const AsyncLoading();
    final result = await ref.read(signUpUseCaseProvider).call(data);
    if (ref.mounted) state = result.toAsyncValue();
  }
}

/// Provider do [SignUpController].
final signUpControllerProvider = AsyncNotifierProvider.autoDispose<SignUpController, void>(SignUpController.new);
