import 'package:eaves/features/auth/domain/value_objects/birth_date.dart';
import 'package:eaves/features/auth/domain/value_objects/cpf.dart';
import 'package:eaves/features/auth/domain/value_objects/email.dart';
import 'package:eaves/features/auth/domain/value_objects/password.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Cpf', () {
    test('aceita CPF válido com ou sem máscara', () {
      expect(Cpf.isValid('529.982.247-25'), isTrue);
      expect(Cpf.isValid('52998224725'), isTrue);
    });

    test('rejeita dígitos verificadores errados, repetidos e tamanho inválido', () {
      expect(Cpf.isValid('529.982.247-24'), isFalse);
      expect(Cpf.isValid('111.111.111-11'), isFalse);
      expect(Cpf.isValid('1234'), isFalse);
    });
  });

  group('Email', () {
    test('valida o formato', () {
      expect(Email.isValid('maria@eaves.com'), isTrue);
      expect(Email.isValid('maria@eaves'), isFalse);
      expect(Email.isValid('maria eaves.com'), isFalse);
    });
  });

  group('Password', () {
    test('mínimo de 8 caracteres', () {
      expect(Password.hasMinLength('1234567'), isFalse);
      expect(Password.hasMinLength('12345678'), isTrue);
    });
  });

  group('BirthDate', () {
    final today = DateTime(2026, 12, 8);

    test('maioridade considera mês e dia', () {
      expect(BirthDate.isAdult(DateTime(2008, 12, 8), today), isTrue);
      expect(BirthDate.isAdult(DateTime(2008, 12, 9), today), isFalse);
      expect(BirthDate.isAdult(DateTime(2009, 1, 1), today), isFalse);
      expect(BirthDate.isAdult(DateTime(1990, 5, 20), today), isTrue);
    });
  });
}
