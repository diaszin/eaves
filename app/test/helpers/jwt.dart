import 'dart:convert';

/// Monta um JWT (sem assinatura válida) com [claims].
String fakeJwt(Map<String, Object?> claims) {
  String part(Object value) => base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
  return '${part(<String, String>{'alg': 'HS256', 'typ': 'JWT'})}.${part(claims)}.signature';
}
