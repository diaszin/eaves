import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/personal_journal/domain/entities/emotion.dart';

part 'emotion_model.g.dart';

/// Item de `GET /personal-journal/emotions`.
@JsonSerializable(createToJson: false)
class EmotionModel {
  /// Cria o modelo.
  const EmotionModel({required this.id, required this.emotion});

  /// Converte do JSON.
  factory EmotionModel.fromJson(Map<String, dynamic> json) => _$EmotionModelFromJson(json);

  /// Id.
  final int id;

  /// Nome.
  final String emotion;

  /// Converte para entidade.
  Emotion toEntity() => Emotion(id: id, name: emotion);
}
