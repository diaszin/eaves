import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:eaves/app.dart';
import 'package:eaves/core/di/core_providers.dart';
import 'package:eaves/core/network/access_token_holder.dart';
import 'package:eaves/core/network/dio_client.dart';
import 'package:eaves/core/router/app_router.dart';
import 'package:eaves/features/auth/data/data_sources/session_local_data_source.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'helpers/jwt.dart';
import 'helpers/memory_key_value_store.dart';

/// API falsa: responde por caminho com JSON fixo.
class _FakeApi implements HttpClientAdapter {
  _FakeApi(this.routes);

  final Map<String, Object?> routes;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final body = routes[options.uri.path];
    return ResponseBody.fromString(
      jsonEncode(body ?? <String, Object?>{'message': 'não encontrado'}),
      body == null ? 404 : 200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  MemoryKeyValueStore sessionStore({String role = 'patient', String name = 'Maria da Silva'}) {
    final expiresAt = DateTime.now().add(const Duration(hours: 1));
    return MemoryKeyValueStore()
      ..values[SessionLocalDataSource.storageKey] = jsonEncode(<String, Object?>{
        'token': fakeJwt(<String, Object?>{
          'sub': 1,
          'exp': expiresAt.millisecondsSinceEpoch ~/ 1000,
          'profile': <String, Object?>{'fullname': name, 'role': role},
        }),
        'expiresAt': expiresAt.millisecondsSinceEpoch,
      });
  }

  final fullApi = <String, Object?>{
    '/survey/phq/daily/verify': <String, Object?>{'answered': false},
    '/survey/phq': <Object?>[
      <String, Object?>{
        'id': 1,
        'title': 'Pouco interesse ou prazer em fazer as coisas',
        'answers': <Object?>[
          <String, Object?>{'id': 11, 'content': 'Nenhuma vez', 'score': 0},
          <String, Object?>{'id': 12, 'content': 'Vários dias', 'score': 1},
        ],
      },
      <String, Object?>{
        'id': 2,
        'title': 'Sentir-se para baixo',
        'answers': <Object?>[
          <String, Object?>{'id': 21, 'content': 'Nenhuma vez', 'score': 0},
        ],
      },
    ],
    '/appointments/': <Object?>[],
    '/employees': <Object?>[
      <String, Object?>{
        'id': 9,
        'profile': <String, Object?>{'fullname': 'Ana Souza'},
      },
    ],
    '/schedules/user/9/slots': <Object?>[
      <String, Object?>{'startTime': '08:00', 'endTime': '09:00'},
      <String, Object?>{'startTime': '10:00', 'endTime': '11:00'},
    ],
    '/personal-journal/emotions': <Object?>[
      <String, Object?>{'id': 1, 'emotion': 'Alegria'},
    ],
    '/personal-journal/': <Object?>[
      <String, Object?>{
        'id': 3,
        'emotion': <String, Object?>{'id': 1, 'emotion': 'Alegria'},
        'createdDate': '2026-12-01T15:00:00.000Z',
      },
    ],
    '/personal-journal/journal/3': <String, Object?>{
      'id': 3,
      'content': 'Hoje foi um bom dia.',
      'emotion': <String, Object?>{'id': 1, 'emotion': 'Alegria'},
      'createdDate': '2026-12-01T15:00:00.000Z',
    },
    '/auth/profile': <String, Object?>{
      'id': 1,
      'email': 'maria@eaves.com',
      'role': 'patient',
      'profile': <String, Object?>{'fullname': 'Maria da Silva', 'emergencyPhone': '71999998888', 'cep': '40000000'},
    },
  };

  Future<ProviderContainer> pumpApp(
    WidgetTester tester, {
    required MemoryKeyValueStore store,
    Map<String, Object?>? api,
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final tokens = AccessTokenHolder();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(store),
          accessTokenHolderProvider.overrideWithValue(tokens),
          dioProvider.overrideWithValue(
            createDioClient(baseUrl: 'http://api.test', tokens: tokens)
              ..httpClientAdapter = _FakeApi(api ?? <String, Object?>{}),
          ),
        ],
        child: const EavesApp(),
      ),
    );
    await settle(tester);
    return ProviderScope.containerOf(tester.element(find.byType(EavesApp)));
  }

  testWidgets('sem sessão abre o login', (tester) async {
    await pumpApp(tester, store: MemoryKeyValueStore());
    expect(tester.takeException(), isNull);
    expect(find.text('Entrar'), findsOneWidget);
  });

  testWidgets('com sessão abre o início com abas, saudação e dados da API', (tester) async {
    final expiresAt = DateTime.now().add(const Duration(hours: 1));
    final store = MemoryKeyValueStore()
      ..values[SessionLocalDataSource.storageKey] = jsonEncode(<String, Object?>{
        'token': fakeJwt(<String, Object?>{
          'sub': 1,
          'exp': expiresAt.millisecondsSinceEpoch ~/ 1000,
          'profile': <String, Object?>{'fullname': 'Maria da Silva', 'role': 'patient'},
        }),
        'expiresAt': expiresAt.millisecondsSinceEpoch,
      });

    await pumpApp(
      tester,
      store: store,
      api: <String, Object?>{
        '/survey/phq/daily/verify': <String, Object?>{'answered': true},
        '/appointments/': <Object?>[
          <String, Object?>{
            'id': 1,
            'status': 'scheduled',
            'initialDate': expiresAt.add(const Duration(days: 2)).toUtc().toIso8601String(),
            'endDate': expiresAt.add(const Duration(days: 2, hours: 1)).toUtc().toIso8601String(),
            'professional': <String, Object?>{
              'id': 9,
              'profile': <String, Object?>{'fullname': 'Ana Souza'},
            },
          },
        ],
      },
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Olá, Maria!'), findsOneWidget);
    expect(find.text('Meu diário'), findsOneWidget);
    expect(find.text('Procurar consultas'), findsOneWidget);
    expect(find.text('Já respondido'), findsOneWidget);
    expect(find.text('Ana Souza'), findsOneWidget);
    expect(find.text('Agendado'), findsOneWidget);
  });

  testWidgets('estagiário não vê a aba de consultas', (tester) async {
    final expiresAt = DateTime.now().add(const Duration(hours: 1));
    final store = MemoryKeyValueStore()
      ..values[SessionLocalDataSource.storageKey] = jsonEncode(<String, Object?>{
        'token': fakeJwt(<String, Object?>{
          'sub': 2,
          'exp': expiresAt.millisecondsSinceEpoch ~/ 1000,
          'profile': <String, Object?>{'fullname': 'João Lima', 'role': 'trainee'},
        }),
        'expiresAt': expiresAt.millisecondsSinceEpoch,
      });

    await pumpApp(tester, store: store, api: <String, Object?>{'/appointments/': <Object?>[]});

    expect(tester.takeException(), isNull);
    expect(find.text('Olá, João!'), findsOneWidget);
    expect(find.text('Procurar consultas'), findsNothing);
  });

  final routes = <String, String>{
    '/journal': 'Seus pensamentos estão sempre seguros aqui',
    '/journal/create': 'Esse aqui é o seu espaço seguro',
    '/journal/3': 'Hoje foi um bom dia.',
    '/appointments': 'Ana Souza',
    '/appointments/create?id=9&fullname=Ana%20Souza': '08:00 a 09:00',
    '/surveys/phq': 'Pouco interesse ou prazer em fazer as coisas',
    '/profile/menu': 'maria@eaves.com',
    '/profile/change': 'Altere seus dados',
    '/profile/change-password': 'Altere sua senha',
    '/legal_terms': 'Termos e Política de Privacidade',
  };

  for (final entry in routes.entries) {
    testWidgets('rota ${entry.key} abre sem erro', (tester) async {
      final container = await pumpApp(tester, store: sessionStore(), api: fullApi);
      container.read(appRouterProvider).go(entry.key);
      await settle(tester);

      expect(tester.takeException(), isNull);
      expect(find.textContaining(entry.value), findsWidgets);
    });
  }
}
