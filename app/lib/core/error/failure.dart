/// Falhas que atravessam as camadas (Dart puro).
///
/// Repositórios convertem exceções de infraestrutura em [Failure]; telas
/// exibem [message] no `EavesBottomSheet.showError`.
sealed class Failure {
  const Failure([this.message]);

  /// Mensagem para o usuário (vinda do servidor, quando houver).
  final String? message;

  @override
  String toString() => '$runtimeType(${message ?? ''})';
}

/// Sem conexão ou tempo esgotado.
final class NetworkFailure extends Failure {
  /// Cria a falha.
  const NetworkFailure([super.message = 'Não foi possível conectar ao servidor. Verifique sua conexão.']);
}

/// Sessão inválida ou expirada (401/403).
final class UnauthorizedFailure extends Failure {
  /// Cria a falha.
  const UnauthorizedFailure([super.message]);
}

/// Recurso não encontrado (404). [details] traz o corpo da resposta.
final class NotFoundFailure extends Failure {
  /// Cria a falha.
  const NotFoundFailure({String? message, this.details = const <String, Object?>{}}) : super(message);

  /// Corpo da resposta de erro.
  final Map<String, Object?> details;
}

/// Erro de validação no servidor (400/409/422).
final class ValidationFailure extends Failure {
  /// Cria a falha.
  const ValidationFailure([super.message]);
}

/// Erro do servidor (5xx ou inesperado).
final class ServerFailure extends Failure {
  /// Cria a falha.
  const ServerFailure({String? message, this.statusCode}) : super(message);

  /// Código HTTP.
  final int? statusCode;
}

/// Erro inesperado no app (ex.: resposta em formato desconhecido).
final class UnexpectedFailure extends Failure {
  /// Cria a falha.
  const UnexpectedFailure([super.message]);
}
