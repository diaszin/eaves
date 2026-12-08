/// Guarda o token de acesso em memória e notifica quando a API o rejeita.
///
/// Equivalente a `setAccessToken`/`setUnauthorizedHandler` de `http.client.ts`.
class AccessTokenHolder {
  /// Token atual (`null` quando não há sessão).
  String? token;

  /// Chamado quando uma requisição autenticada recebe 401/403.
  void Function()? onUnauthorized;
}
