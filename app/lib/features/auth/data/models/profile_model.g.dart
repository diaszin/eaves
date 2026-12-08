// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
  id: (json['id'] as num).toInt(),
  email: json['email'] as String,
  role: json['role'] as String?,
  profile: json['profile'] == null
      ? null
      : ProfileDataModel.fromJson(json['profile'] as Map<String, dynamic>),
);

ProfileDataModel _$ProfileDataModelFromJson(Map<String, dynamic> json) =>
    ProfileDataModel(
      fullname: json['fullname'] as String?,
      birthDate: json['birthDate'] as String?,
      document: json['document'] as String?,
      race: json['race'] as String?,
      incomeBraket: json['incomeBraket'] as String?,
      emergencyPhone: json['emergencyPhone'] as String?,
      cep: json['cep'] as String?,
    );
