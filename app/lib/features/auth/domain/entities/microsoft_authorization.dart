import 'package:freezed_annotation/freezed_annotation.dart';

part 'microsoft_authorization.freezed.dart';

/// Código de autorização obtido no Microsoft Entra ID (fluxo PKCE).
@freezed
abstract class MicrosoftAuthorization with _$MicrosoftAuthorization {
  /// Cria a autorização.
  const factory MicrosoftAuthorization({
    required String code,
    required String codeVerifier,
    required String redirectUri,
  }) = _MicrosoftAuthorization;
}
