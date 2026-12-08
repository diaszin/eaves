// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JournalEntryModel _$JournalEntryModelFromJson(Map<String, dynamic> json) =>
    JournalEntryModel(
      id: (json['id'] as num).toInt(),
      emotion: EmotionModel.fromJson(json['emotion'] as Map<String, dynamic>),
      createdDate: DateTime.parse(json['createdDate'] as String),
      content: json['content'] as String?,
    );
