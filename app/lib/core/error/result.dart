import 'package:eaves/core/error/failure.dart';

/// Resultado de uma operação que pode falhar, sem exceções.
sealed class Result<T> {
  const Result();

  /// Sucesso.
  const factory Result.ok(T value) = Ok<T>;

  /// Falha.
  const factory Result.err(Failure failure) = Err<T>;

  /// Se é sucesso.
  bool get isOk => this is Ok<T>;

  /// Valor em caso de sucesso.
  T? get valueOrNull => switch (this) {
    Ok<T>(:final value) => value,
    Err<T>() => null,
  };

  /// Falha, se houver.
  Failure? get failureOrNull => switch (this) {
    Ok<T>() => null,
    Err<T>(:final failure) => failure,
  };

  /// Transforma o valor de sucesso.
  Result<R> map<R>(R Function(T value) transform) => switch (this) {
    Ok<T>(:final value) => Result<R>.ok(transform(value)),
    Err<T>(:final failure) => Result<R>.err(failure),
  };

  /// Encadeia outra operação assíncrona.
  Future<Result<R>> andThen<R>(Future<Result<R>> Function(T value) next) async => switch (this) {
    Ok<T>(:final value) => next(value),
    Err<T>(:final failure) => Result<R>.err(failure),
  };

  /// Retorna o valor ou lança a [Failure] (para uso com `AsyncValue.guard`).
  T getOrThrow() => switch (this) {
    Ok<T>(:final value) => value,
    Err<T>(:final failure) => throw FailureException(failure),
  };
}

/// Sucesso.
final class Ok<T> extends Result<T> {
  /// Cria um sucesso.
  const Ok(this.value);

  /// Valor.
  final T value;
}

/// Falha.
final class Err<T> extends Result<T> {
  /// Cria uma falha.
  const Err(this.failure);

  /// Falha.
  final Failure failure;
}

/// Exceção que carrega uma [Failure] (usada na fronteira com `AsyncValue`).
final class FailureException implements Exception {
  /// Cria a exceção.
  const FailureException(this.failure);

  /// Falha.
  final Failure failure;

  @override
  String toString() => failure.toString();
}
