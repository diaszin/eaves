import 'package:flutter_test/flutter_test.dart';

import 'package:eaves_design_system/eaves_design_system.dart';

void main() {
  group('EavesMask', () {
    test('formata CPF', () {
      expect(EavesMask.cpf.format('12345678900'), '123.456.789-00');
      expect(EavesMask.cpf.format('1234'), '123.4');
      expect(EavesMask.cpf.format('123456789001234'), '123.456.789-00');
    });

    test('formata telefone fixo e celular', () {
      expect(EavesMask.phone.format('7133334444'), '(71) 3333-4444');
      expect(EavesMask.phone.format('71999998888'), '(71) 99999-8888');
    });

    test('formata CEP', () {
      expect(EavesMask.cep.format('40000000'), '40000-000');
    });

    test('remove a máscara', () {
      expect(EavesMask.unmask('(71) 99999-8888'), '71999998888');
    });
  });

  test('EavesAvatar.initialsOf usa as duas primeiras palavras', () {
    expect(EavesAvatar.initialsOf('  maria  da silva '), 'MD');
    expect(EavesAvatar.initialsOf('Ana'), 'A');
    expect(EavesAvatar.initialsOf(''), '');
  });
}
