// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredSessionModel _$StoredSessionModelFromJson(Map<String, dynamic> json) =>
    StoredSessionModel(
      token: json['token'] as String,
      expiresAt: (json['expiresAt'] as num).toInt(),
    );

Map<String, dynamic> _$StoredSessionModelToJson(StoredSessionModel instance) =>
    <String, dynamic>{'token': instance.token, 'expiresAt': instance.expiresAt};
