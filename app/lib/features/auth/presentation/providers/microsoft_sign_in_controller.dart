import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/error/result.dart';
import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_sign_in_outcome.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';
import 'package:eaves/features/auth/presentation/providers/session_controller.dart';

/// Login com Microsoft.
class MicrosoftSignInController extends AsyncNotifier<MicrosoftSignInOutcome?> {
  @override
  Future<MicrosoftSignInOutcome?> build() async => null;

  /// Abre o login Microsoft.
  Future<void> submit() async {
    state = const AsyncLoading();
    final result = await ref.read(signInWithMicrosoftUseCaseProvider).call();
    if (!ref.mounted) return;
    if (result case Ok(value: MicrosoftSignedIn(:final session))) {
      ref.read(sessionControllerProvider.notifier).signedIn(session);
    }
    state = result.toAsyncValue();
  }
}

/// Provider do [MicrosoftSignInController].
final microsoftSignInControllerProvider =
    AsyncNotifierProvider.autoDispose<MicrosoftSignInController, MicrosoftSignInOutcome?>(
      MicrosoftSignInController.new,
    );
