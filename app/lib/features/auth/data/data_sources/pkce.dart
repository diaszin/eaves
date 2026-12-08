import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Par verificador/desafio do PKCE (RFC 7636, método S256).
class Pkce {
  /// Cria o par a partir de um verificador.
  Pkce.fromVerifier(this.verifier) : challenge = challengeFor(verifier);

  /// Gera um par aleatório.
  factory Pkce.generate([Random? random]) {
    const charset = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~';
    final source = random ?? Random.secure();
    final verifier = List.generate(64, (_) => charset[source.nextInt(charset.length)]).join();
    return Pkce.fromVerifier(verifier);
  }

  /// Verificador (segredo enviado à API).
  final String verifier;

  /// Desafio (enviado ao Entra ID).
  final String challenge;

  /// `BASE64URL(SHA256(verifier))` sem preenchimento.
  static String challengeFor(String verifier) =>
      base64UrlEncode(sha256.convert(ascii.encode(verifier)).bytes).replaceAll('=', '');

  /// Valor aleatório para o parâmetro `state`.
  static String randomState([Random? random]) {
    final source = random ?? Random.secure();
    return base64UrlEncode(List<int>.generate(24, (_) => source.nextInt(256))).replaceAll('=', '');
  }
}
