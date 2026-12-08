import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/env/env.dart';
import 'package:eaves/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:eaves/features/auth/data/data_sources/microsoft_auth_data_source.dart';
import 'package:eaves/features/auth/data/data_sources/session_local_data_source.dart';
import 'package:eaves/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:eaves/features/auth/data/repositories/microsoft_auth_gateway_impl.dart';
import 'package:eaves/features/auth/data/repositories/session_repository_impl.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';
import 'package:eaves/features/auth/domain/repositories/microsoft_auth_gateway.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';
import 'package:eaves/features/auth/domain/use_cases/change_password_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/forgot_password_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/get_profile_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/reset_password_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/restore_session_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/sign_in_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/sign_in_with_microsoft_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/sign_out_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/sign_up_use_case.dart';
import 'package:eaves/features/auth/domain/use_cases/update_profile_use_case.dart';

// Composição de dependências da feature auth (data → domain).

/// Repositório de conta.
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(AuthRemoteDataSource(ref.watch(dioProvider))),
);

/// Repositório de sessão.
final sessionRepositoryProvider = Provider<SessionRepository>(
  (ref) =>
      SessionRepositoryImpl(SessionLocalDataSource(ref.watch(keyValueStoreProvider)), clock: ref.watch(clockProvider)),
);

/// Gateway do login Microsoft.
final microsoftAuthGatewayProvider = Provider<MicrosoftAuthGateway>(
  (ref) => const MicrosoftAuthGatewayImpl(
    MicrosoftAuthDataSource(clientId: Env.microsoftClientId, webRedirectUri: Env.microsoftRedirectUrl),
  ),
);

/// Login com e-mail e senha.
final signInUseCaseProvider = Provider(
  (ref) => SignInUseCase(ref.watch(authRepositoryProvider), ref.watch(sessionRepositoryProvider)),
);

/// Login com Microsoft.
final signInWithMicrosoftUseCaseProvider = Provider(
  (ref) => SignInWithMicrosoftUseCase(
    ref.watch(microsoftAuthGatewayProvider),
    ref.watch(authRepositoryProvider),
    ref.watch(sessionRepositoryProvider),
  ),
);

/// Restaurar sessão.
final restoreSessionUseCaseProvider = Provider((ref) => RestoreSessionUseCase(ref.watch(sessionRepositoryProvider)));

/// Sair.
final signOutUseCaseProvider = Provider((ref) => SignOutUseCase(ref.watch(sessionRepositoryProvider)));

/// Cadastro.
final signUpUseCaseProvider = Provider((ref) => SignUpUseCase(ref.watch(authRepositoryProvider)));

/// Esqueci a senha.
final forgotPasswordUseCaseProvider = Provider((ref) => ForgotPasswordUseCase(ref.watch(authRepositoryProvider)));

/// Redefinir senha.
final resetPasswordUseCaseProvider = Provider((ref) => ResetPasswordUseCase(ref.watch(authRepositoryProvider)));

/// Buscar perfil.
final getProfileUseCaseProvider = Provider((ref) => GetProfileUseCase(ref.watch(authRepositoryProvider)));

/// Alterar perfil.
final updateProfileUseCaseProvider = Provider((ref) => UpdateProfileUseCase(ref.watch(authRepositoryProvider)));

/// Trocar senha.
final changePasswordUseCaseProvider = Provider((ref) => ChangePasswordUseCase(ref.watch(authRepositoryProvider)));
