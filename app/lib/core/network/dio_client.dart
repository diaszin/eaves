import 'package:dio/dio.dart';

import 'package:eaves/core/env/env.dart';
import 'package:eaves/core/network/access_token_holder.dart';

/// Cria o cliente HTTP da API Eaves.
///
/// - adiciona `Authorization: Bearer <token>`;
/// - em 401/403 com token, limpa o token e avisa a sessão;
/// - aplica o mesmo timeout a todas as requisições.
Dio createDioClient({required String baseUrl, required AccessTokenHolder tokens}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: Env.requestTimeout,
      receiveTimeout: Env.requestTimeout,
      sendTimeout: Env.requestTimeout,
      contentType: Headers.jsonContentType,
      responseType: ResponseType.json,
    ),
  );
  dio.interceptors.add(AuthInterceptor(tokens));
  return dio;
}

/// Interceptor de autenticação.
class AuthInterceptor extends Interceptor {
  /// Cria o interceptor.
  AuthInterceptor(this._tokens);

  final AccessTokenHolder _tokens;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokens.token;
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode;
    final sentToken = err.requestOptions.headers.containsKey('Authorization');
    if ((status == 401 || status == 403) && sentToken && _tokens.token != null) {
      _tokens.token = null;
      _tokens.onUnauthorized?.call();
    }
    handler.next(err);
  }
}
