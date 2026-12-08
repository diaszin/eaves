import 'package:freezed_annotation/freezed_annotation.dart';

part 'professional.freezed.dart';

/// Profissional que atende (estagiário).
@freezed
abstract class Professional with _$Professional {
  /// Cria o profissional.
  const factory Professional({required int id, required String fullName}) = _Professional;
}
