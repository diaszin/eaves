import 'package:freezed_annotation/freezed_annotation.dart';

part 'emotion.freezed.dart';

/// Emoção que classifica uma entrada do diário.
@freezed
abstract class Emotion with _$Emotion {
  /// Cria a emoção.
  const factory Emotion({required int id, required String name}) = _Emotion;
}
