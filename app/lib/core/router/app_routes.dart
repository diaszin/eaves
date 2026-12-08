/// Caminhos de rota (iguais aos do app Expo, para não quebrar links de e-mail).
abstract final class AppRoutes {
  /// Carregamento inicial da sessão.
  static const String splash = '/splash';

  /// Login.
  static const String signIn = '/sign-in';

  /// Cadastro (`?email=&redirectByMicrosoftLogin=1`).
  static const String signUp = '/sign-up';

  /// Esqueci a senha.
  static const String forgotPassword = '/forgot-password';

  /// Redefinição de senha (`?token=`).
  static const String resetPassword = '/reset-password';

  /// Termos de consentimento.
  static const String legalTerms = '/legal_terms';

  /// Início (aba).
  static const String home = '/';

  /// Diário (aba).
  static const String journal = '/journal';

  /// Nova entrada do diário.
  static const String journalCreate = '/journal/create';

  /// Entrada do diário.
  static String journalEntry(int id) => '/journal/$id';

  /// Profissionais (aba).
  static const String appointments = '/appointments';

  /// Agendamento (`?id=&fullname=`).
  static const String appointmentsCreate = '/appointments/create';

  /// Questionário PHQ.
  static const String phq = '/surveys/phq';

  /// Menu do perfil.
  static const String profileMenu = '/profile/menu';

  /// Editar perfil.
  static const String profileEdit = '/profile/change';

  /// Trocar senha.
  static const String profileChangePassword = '/profile/change-password';

  /// Acessíveis sem login.
  static const Set<String> public = <String>{signIn, signUp, forgotPassword, resetPassword, legalTerms};

  /// Só fazem sentido sem login.
  static const Set<String> guestOnly = <String>{signIn, signUp, forgotPassword};
}
