import 'package:eaves/features/auth/domain/entities/auth_session.dart';

/// Resultado do login com Microsoft.
sealed class MicrosoftSignInOutcome {
  const MicrosoftSignInOutcome();
}

/// Autenticado com sucesso.
final class MicrosoftSignedIn extends MicrosoftSignInOutcome {
  /// Cria o resultado.
  const MicrosoftSignedIn(this.session);

  /// Sessão criada.
  final AuthSession session;
}

/// A conta Microsoft não tem cadastro no Eaves; seguir para o cadastro.
final class MicrosoftNeedsSignUp extends MicrosoftSignInOutcome {
  /// Cria o resultado.
  const MicrosoftNeedsSignUp(this.email);

  /// E-mail da conta Microsoft.
  final String email;
}

/// O usuário fechou a janela de login.
final class MicrosoftSignInCancelled extends MicrosoftSignInOutcome {
  /// Cria o resultado.
  const MicrosoftSignInCancelled();
}
