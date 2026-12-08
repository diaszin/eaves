// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'professional_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfessionalModel _$ProfessionalModelFromJson(Map<String, dynamic> json) =>
    ProfessionalModel(
      id: (json['id'] as num).toInt(),
      profile: json['profile'] == null
          ? null
          : PersonNameModel.fromJson(json['profile'] as Map<String, dynamic>),
    );

PersonNameModel _$PersonNameModelFromJson(Map<String, dynamic> json) =>
    PersonNameModel(fullname: json['fullname'] as String?);
