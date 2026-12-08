import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/surveys/domain/entities/phq_question.dart';

part 'phq_question_model.g.dart';

/// Item de `GET /survey/phq`.
@JsonSerializable(createToJson: false)
class PhqQuestionModel {
  /// Cria o modelo.
  const PhqQuestionModel({required this.id, required this.title, this.answers = const <PhqAnswerModel>[]});

  /// Converte do JSON.
  factory PhqQuestionModel.fromJson(Map<String, dynamic> json) => _$PhqQuestionModelFromJson(json);

  /// Id.
  final int id;

  /// Enunciado.
  final String title;

  /// Alternativas.
  final List<PhqAnswerModel> answers;

  /// Converte para entidade.
  PhqQuestion toEntity() =>
      PhqQuestion(id: id, title: title, answers: answers.map((answer) => answer.toEntity()).toList());
}

/// Alternativa de uma pergunta.
@JsonSerializable(createToJson: false)
class PhqAnswerModel {
  /// Cria o modelo.
  const PhqAnswerModel({required this.id, required this.content, this.score = 0});

  /// Converte do JSON.
  factory PhqAnswerModel.fromJson(Map<String, dynamic> json) => _$PhqAnswerModelFromJson(json);

  /// Id.
  final int id;

  /// Texto.
  final String content;

  /// Pontuação.
  final int score;

  /// Converte para entidade.
  PhqAnswer toEntity() => PhqAnswer(id: id, content: content, score: score);
}
