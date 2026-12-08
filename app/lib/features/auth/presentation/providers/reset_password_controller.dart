import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';

/// Redefinição de senha.
class ResetPasswordController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia a nova senha.
  Future<void> submit({required String token, required String password}) async {
    state = const AsyncLoading();
    final result = await ref.read(resetPasswordUseCaseProvider).call(token: token, password: password);
    if (ref.mounted) state = result.toAsyncValue();
  }
}

/// Provider do [ResetPasswordController].
final resetPasswordControllerProvider = AsyncNotifierProvider.autoDispose<ResetPasswordController, void>(
  ResetPasswordController.new,
);
