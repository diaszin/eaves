import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_sign_in_outcome.dart';
import 'package:eaves/features/auth/domain/repositories/auth_repository.dart';
import 'package:eaves/features/auth/domain/repositories/microsoft_auth_gateway.dart';
import 'package:eaves/features/auth/domain/repositories/session_repository.dart';

/// Login com Microsoft: autoriza no Entra ID, troca o código na API e salva a
/// sessão. Se a conta não existir, pede o cadastro com o e-mail da Microsoft.
class SignInWithMicrosoftUseCase {
  /// Cria o caso de uso.
  const SignInWithMicrosoftUseCase(this._gateway, this._auth, this._session);

  final MicrosoftAuthGateway _gateway;
  final AuthRepository _auth;
  final SessionRepository _session;

  /// Executa.
  Future<Result<MicrosoftSignInOutcome>> call() async {
    final authorization = await _gateway.authorize();
    switch (authorization) {
      case Err(:final failure):
        return Result.err(failure);
      case Ok(value: null):
        return const Result.ok(MicrosoftSignInCancelled());
      case Ok(:final value?):
        final token = await _auth.signInWithMicrosoft(value);
        if (token case Err(failure: NotFoundFailure(:final details))) {
          final email = details['email'];
          if (email is String && email.isNotEmpty) {
            return Result.ok(MicrosoftNeedsSignUp(email));
          }
        }
        final session = await token.andThen(_session.save);
        return session.map(MicrosoftSignedIn.new);
    }
  }
}
