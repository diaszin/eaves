import 'package:eaves/core/error/result.dart';
import 'package:eaves/features/auth/domain/entities/microsoft_authorization.dart';

/// Abre o login do Microsoft Entra ID e devolve o código de autorização.
abstract interface class MicrosoftAuthGateway {
  /// Retorna `Ok(null)` se o usuário cancelar.
  Future<Result<MicrosoftAuthorization?>> authorize();
}
