/// Configuração de build, injetada com `--dart-define-from-file=env/<amb>.json`.
abstract final class Env {
  /// URL base da API Eaves.
  static const String apiUrl = String.fromEnvironment('API_URL', defaultValue: 'http://localhost:3000');

  /// Client ID do app no Microsoft Entra ID.
  static const String microsoftClientId = String.fromEnvironment('MICROSOFT_CLIENT_ID');

  /// URI de retorno do login Microsoft no web (ex.: https://app/auth.html).
  static const String microsoftRedirectUrl = String.fromEnvironment('MICROSOFT_REDIRECT_URL');

  /// URI de retorno do login Microsoft nos apps nativos.
  static const String microsoftNativeRedirectUri = 'eaves://auth';

  /// Esquema de deep link do app.
  static const String urlScheme = 'eaves';

  /// Tempo máximo de cada requisição.
  static const Duration requestTimeout = Duration(seconds: 5);
}
