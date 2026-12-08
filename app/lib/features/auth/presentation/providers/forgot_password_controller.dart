import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';

/// Solicitação do link de redefinição.
class ForgotPasswordController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia o pedido.
  Future<void> submit(String email) async {
    state = const AsyncLoading();
    final result = await ref.read(forgotPasswordUseCaseProvider).call(email);
    if (ref.mounted) state = result.toAsyncValue();
  }
}

/// Provider do [ForgotPasswordController].
final forgotPasswordControllerProvider = AsyncNotifierProvider.autoDispose<ForgotPasswordController, void>(
  ForgotPasswordController.new,
);
