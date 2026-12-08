import 'package:eaves/core/error/failure.dart';
import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/data/data_sources/microsoft_auth_data_source.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_authorization.dart';
import 'package:eaves/features/auth/domain/repositories/microsoft_auth_gateway.dart';

/// Implementação de [MicrosoftAuthGateway] com `flutter_web_auth_2`.
class MicrosoftAuthGatewayImpl implements MicrosoftAuthGateway {
  /// Cria o gateway.
  const MicrosoftAuthGatewayImpl(this._dataSource);

  final MicrosoftAuthDataSource _dataSource;

  @override
  Future<Result<MicrosoftAuthorization?>> authorize() async {
    try {
      final result = await _dataSource.authorize();
      if (result == null) return const Result.ok(null);
      return Result.ok(
        MicrosoftAuthorization(code: result.code, codeVerifier: result.codeVerifier, redirectUri: result.redirectUri),
      );
    } on MicrosoftAuthException catch (error) {
      return Result.err(UnexpectedFailure(error.message));
    } on Object {
      return const Result.err(UnexpectedFailure('Não foi possível concluir o login com Microsoft.'));
    }
  }
}
