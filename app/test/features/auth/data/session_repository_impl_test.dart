import 'dart:convert';

import 'package:eaves/core/error/failure.dart';
import 'package:eaves/features/auth/data/data_sources/session_local_data_source.dart';
import 'package:eaves/features/auth/data/repositories/session_repository_impl.dart';
import 'package:eaves/features/auth/domain/entities/auth_token.dart';
import 'package:eaves/features/auth/domain/value_objects/user_role.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/jwt.dart';
import '../../../helpers/memory_key_value_store.dart';

void main() {
  final now = DateTime(2026, 12, 8, 10);
  late MemoryKeyValueStore store;
  late SessionRepositoryImpl repository;

  int seconds(DateTime value) => value.millisecondsSinceEpoch ~/ 1000;

  String token({DateTime? exp, String role = 'patient'}) => fakeJwt(<String, Object?>{
    'sub': 7,
    'exp': seconds(exp ?? now.add(const Duration(hours: 2))),
    'profile': <String, Object?>{'fullname': 'Maria da Silva', 'role': role},
  });

  setUp(() {
    store = MemoryKeyValueStore();
    repository = SessionRepositoryImpl(SessionLocalDataSource(store), clock: () => now);
  });

  test('save grava a sessão e lê as claims do JWT', () async {
    final result = await repository.save(AuthToken(accessToken: token(), expiresInSeconds: 3600));
    final session = result.valueOrNull!;
    expect(session.user.id, '7');
    expect(session.user.firstName, 'Maria');
    expect(session.user.role, UserRole.patient);
    expect(session.expiresAt, now.add(const Duration(hours: 1)));
    expect(store.values[SessionLocalDataSource.storageKey], isNotNull);
  });

  test('save rejeita JWT malformado', () async {
    final result = await repository.save(const AuthToken(accessToken: 'nao-e-jwt', expiresInSeconds: 3600));
    expect(result.failureOrNull, isA<UnexpectedFailure>());
    expect(store.values, isEmpty);
  });

  test('restore devolve a sessão válida', () async {
    await repository.save(AuthToken(accessToken: token(), expiresInSeconds: 3600));
    expect(await repository.restore(), isNotNull);
  });

  test('restore descarta sessão expirada pelo exp do JWT', () async {
    store.values[SessionLocalDataSource.storageKey] = jsonEncode(<String, Object?>{
      'token': token(exp: now.subtract(const Duration(minutes: 1))),
      'expiresAt': now.add(const Duration(hours: 1)).millisecondsSinceEpoch,
    });
    expect(await repository.restore(), isNull);
    expect(store.values, isEmpty);
  });

  test('restore descarta sessão expirada pelo expiresAt salvo', () async {
    store.values[SessionLocalDataSource.storageKey] = jsonEncode(<String, Object?>{
      'token': token(),
      'expiresAt': now.subtract(const Duration(seconds: 1)).millisecondsSinceEpoch,
    });
    expect(await repository.restore(), isNull);
  });

  test('restore descarta formato inválido', () async {
    store.values[SessionLocalDataSource.storageKey] = '{"token": 1}';
    expect(await repository.restore(), isNull);
    store.values[SessionLocalDataSource.storageKey] = 'lixo';
    expect(await repository.restore(), isNull);
  });

  test('clear apaga a sessão', () async {
    await repository.save(AuthToken(accessToken: token(), expiresInSeconds: 3600));
    await repository.clear();
    expect(store.values, isEmpty);
  });
}
