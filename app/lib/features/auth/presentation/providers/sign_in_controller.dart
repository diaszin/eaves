import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';
import 'package:eaves/features/auth/presentation/providers/session_controller.dart';

/// Login com e-mail e senha.
class SignInController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia as credenciais.
  Future<void> submit({required String email, required String password}) async {
    state = const AsyncLoading();
    final result = await ref.read(signInUseCaseProvider).call(email: email, password: password);
    if (!ref.mounted) return;
    if (result case Ok(:final value)) ref.read(sessionControllerProvider.notifier).signedIn(value);
    state = result.map((_) {}).toAsyncValue();
  }
}

/// Provider do [SignInController].
final signInControllerProvider = AsyncNotifierProvider.autoDispose<SignInController, void>(SignInController.new);
