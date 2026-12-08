import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

import 'package:eaves/core/env/env.dart';
import 'package:eaves/features/auth/data/data_sources/pkce.dart';

/// Resultado bruto da janela de login Microsoft.
typedef MicrosoftCodeResult = ({String code, String codeVerifier, String redirectUri});

/// Erro devolvido pelo Entra ID na URL de retorno.
class MicrosoftAuthException implements Exception {
  /// Cria a exceção.
  const MicrosoftAuthException(this.message);

  /// Mensagem.
  final String message;

  @override
  String toString() => message;
}

/// Abre o fluxo de código de autorização com PKCE no tenant `common`.
class MicrosoftAuthDataSource {
  /// Cria o data source.
  const MicrosoftAuthDataSource({
    required this.clientId,
    required this.webRedirectUri,
    this.authenticate = FlutterWebAuth2.authenticate,
  });

  /// Client ID no Entra ID.
  final String clientId;

  /// URI de retorno usada no web.
  final String webRedirectUri;

  /// Função que abre o navegador (injetável para testes).
  final Future<String> Function({
    required String url,
    required String callbackUrlScheme,
    FlutterWebAuth2Options options,
  })
  authenticate;

  static const String _authorizeEndpoint = 'https://login.microsoftonline.com/common/oauth2/v2.0/authorize';

  /// URI de retorno da plataforma atual.
  String get redirectUri => kIsWeb ? webRedirectUri : Env.microsoftNativeRedirectUri;

  /// Retorna o código, ou `null` se o usuário cancelar.
  Future<MicrosoftCodeResult?> authorize() async {
    if (clientId.isEmpty) {
      throw const MicrosoftAuthException('Login com Microsoft não configurado (MICROSOFT_CLIENT_ID).');
    }

    final pkce = Pkce.generate();
    final state = Pkce.randomState();
    final url = Uri.parse(_authorizeEndpoint).replace(
      queryParameters: <String, String>{
        'client_id': clientId,
        'response_type': 'code',
        'redirect_uri': redirectUri,
        'response_mode': 'query',
        'scope': 'openid profile email',
        'prompt': 'select_account',
        'code_challenge': pkce.challenge,
        'code_challenge_method': 'S256',
        'state': state,
      },
    );

    final String callback;
    try {
      callback = await authenticate(
        url: url.toString(),
        callbackUrlScheme: kIsWeb ? Uri.parse(redirectUri).scheme : Env.urlScheme,
        options: const FlutterWebAuth2Options(preferEphemeral: true),
      );
    } on PlatformException catch (error) {
      if (error.code == 'CANCELED') return null;
      rethrow;
    }

    final params = Uri.parse(callback).queryParameters;
    final error = params['error'];
    if (error == 'access_denied') return null;
    if (error != null) throw MicrosoftAuthException(params['error_description'] ?? error);
    if (params['state'] != state) {
      throw const MicrosoftAuthException('Resposta de login inválida. Tente novamente.');
    }
    final code = params['code'];
    if (code == null || code.isEmpty) {
      throw const MicrosoftAuthException('O login com Microsoft não retornou um código.');
    }
    return (code: code, codeVerifier: pkce.verifier, redirectUri: redirectUri);
  }
}
