// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AppointmentModel _$AppointmentModelFromJson(Map<String, dynamic> json) =>
    AppointmentModel(
      id: (json['id'] as num).toInt(),
      initialDate: DateTime.parse(json['initialDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      status: json['status'] as String?,
      professional: json['professional'] == null
          ? null
          : ProfessionalModel.fromJson(
              json['professional'] as Map<String, dynamic>,
            ),
    );
