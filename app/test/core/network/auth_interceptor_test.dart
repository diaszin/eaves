import 'package:dio/dio.dart';
import 'package:eaves/core/network/access_token_holder.dart';
import 'package:eaves/core/network/dio_client.dart';
import 'package:flutter_test/flutter_test.dart';

/// Adaptador que responde com [status] e registra a última requisição.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status);

  final int status;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      '{"message":"x"}',
      status,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late AccessTokenHolder tokens;
  late int unauthorizedCalls;

  setUp(() {
    unauthorizedCalls = 0;
    tokens = AccessTokenHolder()
      ..token = 'abc'
      ..onUnauthorized = () => unauthorizedCalls++;
  });

  Dio client(_FakeAdapter adapter) =>
      createDioClient(baseUrl: 'http://api.test', tokens: tokens)..httpClientAdapter = adapter;

  test('envia o Bearer quando há token', () async {
    final adapter = _FakeAdapter(200);
    await client(adapter).get<void>('/x');
    expect(adapter.last!.headers['Authorization'], 'Bearer abc');
  });

  for (final status in <int>[401, 403]) {
    test('$status com token encerra a sessão', () async {
      await expectLater(client(_FakeAdapter(status)).get<void>('/x'), throwsA(isA<DioException>()));
      expect(tokens.token, isNull);
      expect(unauthorizedCalls, 1);
    });
  }

  test('outros erros não encerram a sessão', () async {
    await expectLater(client(_FakeAdapter(500)).get<void>('/x'), throwsA(isA<DioException>()));
    expect(tokens.token, 'abc');
    expect(unauthorizedCalls, 0);
  });

  test('401 sem token (ex.: login) não dispara logout', () async {
    tokens.token = null;
    await expectLater(client(_FakeAdapter(401)).get<void>('/x'), throwsA(isA<DioException>()));
    expect(unauthorizedCalls, 0);
  });
}
