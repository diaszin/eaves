// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'phq_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PhqQuestionModel _$PhqQuestionModelFromJson(Map<String, dynamic> json) =>
    PhqQuestionModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      answers:
          (json['answers'] as List<dynamic>?)
              ?.map((e) => PhqAnswerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <PhqAnswerModel>[],
    );

PhqAnswerModel _$PhqAnswerModelFromJson(Map<String, dynamic> json) =>
    PhqAnswerModel(
      id: (json['id'] as num).toInt(),
      content: json['content'] as String,
      score: (json['score'] as num?)?.toInt() ?? 0,
    );
