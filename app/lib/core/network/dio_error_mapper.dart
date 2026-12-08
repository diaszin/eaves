import 'package:dio/dio.dart';

import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';

/// Converte exceções em [Failure].
Failure mapErrorToFailure(Object error) {
  if (error is FailureException) return error.failure;
  if (error is! DioException) {
    return UnexpectedFailure(error is FormatException ? error.message : null);
  }

  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
      return const NetworkFailure();
    case DioExceptionType.cancel:
    case DioExceptionType.badCertificate:
    case DioExceptionType.unknown:
      return error.response == null ? const NetworkFailure() : _fromResponse(error.response!);
    case DioExceptionType.badResponse:
      return _fromResponse(error.response!);
  }
}

Failure _fromResponse(Response<dynamic> response) {
  final data = response.data;
  final details = data is Map
      ? data.map((key, value) => MapEntry(key.toString(), value as Object?))
      : <String, Object?>{};
  final message = _messageFrom(details['message']);
  final status = response.statusCode ?? 0;

  return switch (status) {
    401 || 403 => UnauthorizedFailure(message),
    404 => NotFoundFailure(message: message, details: details),
    400 || 409 || 422 => ValidationFailure(message),
    _ => ServerFailure(message: message, statusCode: status),
  };
}

String? _messageFrom(Object? raw) {
  if (raw is String) return raw;
  if (raw is List) return raw.map((item) => item.toString()).join(' ');
  return null;
}

/// Executa [body] e converte exceções em `Result.err`.
Future<Result<T>> guardRequest<T>(Future<T> Function() body) async {
  try {
    return Result<T>.ok(await body());
  } on Object catch (error) {
    return Result<T>.err(mapErrorToFailure(error));
  }
}
