import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/presentation/async_action.dart';
import 'package:eaves/features/auth/domain/entities/profile_update.dart';
import 'package:eaves/features/auth/domain/entities/user_profile.dart';
import 'package:eaves/features/auth/presentation/providers/auth_providers.dart';
import 'package:eaves/features/auth/presentation/providers/session_controller.dart';

/// Perfil do usuário (`["user", "profile"]`).
final profileProvider = FutureProvider.autoDispose<UserProfile>(
  (ref) async => (await ref.watch(getProfileUseCaseProvider).call()).getOrThrow(),
);

/// Salva alterações do perfil.
class UpdateProfileController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia [update].
  Future<void> submit(ProfileUpdate update) async {
    state = const AsyncLoading();
    final result = await ref.read(updateProfileUseCaseProvider).call(update);
    if (!ref.mounted) return;
    if (result.isOk) ref.invalidate(profileProvider);
    state = result.toAsyncValue();
  }
}

/// Provider do [UpdateProfileController].
final updateProfileControllerProvider = AsyncNotifierProvider.autoDispose<UpdateProfileController, void>(
  UpdateProfileController.new,
);

/// Troca a senha.
class ChangePasswordController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Envia a troca.
  Future<void> submit({required String oldPassword, required String newPassword}) async {
    state = const AsyncLoading();
    final result = await ref
        .read(changePasswordUseCaseProvider)
        .call(oldPassword: oldPassword, newPassword: newPassword);
    if (!ref.mounted) return;
    state = result.toAsyncValue();
  }
}

/// Provider do [ChangePasswordController].
final changePasswordControllerProvider = AsyncNotifierProvider.autoDispose<ChangePasswordController, void>(
  ChangePasswordController.new,
);

/// Sai do app.
class SignOutController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Encerra a sessão (o roteador leva ao login).
  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(sessionControllerProvider.notifier).signOut());
  }
}

/// Provider do [SignOutController].
final signOutControllerProvider = AsyncNotifierProvider.autoDispose<SignOutController, void>(SignOutController.new);
