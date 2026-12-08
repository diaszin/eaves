import 'dart:math';

import 'package:eaves/features/auth/data/data_sources/pkce.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('challenge = BASE64URL(SHA256(verifier)) sem preenchimento', () {
    // Referência calculada de forma independente (Python hashlib + base64.urlsafe_b64encode).
    expect(
      Pkce.challengeFor('dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFzbN84'),
      'GnVSeY6uTex8veDetPnYlee5BfXyYzpeIjzFpDTfDCE',
    );
  });

  test('verificador gerado tem tamanho e alfabeto válidos', () {
    final pkce = Pkce.generate(Random(1));
    expect(pkce.verifier.length, inInclusiveRange(43, 128));
    expect(RegExp(r'^[A-Za-z0-9\-._~]+$').hasMatch(pkce.verifier), isTrue);
    expect(pkce.challenge, Pkce.challengeFor(pkce.verifier));
    expect(pkce.challenge.contains('='), isFalse);
  });

  test('state aleatório não se repete', () {
    expect(Pkce.randomState(), isNot(Pkce.randomState()));
  });
}
