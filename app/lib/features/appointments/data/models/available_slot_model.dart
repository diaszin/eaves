import 'package:json_annotation/json_annotation.dart';

import 'package:eaves/features/appointments/domain/entities/available_slot.dart';

part 'available_slot_model.g.dart';

/// Item de `GET /schedules/user/:id/slots`.
@JsonSerializable(createToJson: false)
class AvailableSlotModel {
  /// Cria o modelo.
  const AvailableSlotModel({required this.startTime, required this.endTime});

  /// Converte do JSON.
  factory AvailableSlotModel.fromJson(Map<String, dynamic> json) => _$AvailableSlotModelFromJson(json);

  /// Início ("08:00").
  final String startTime;

  /// Fim ("09:00").
  final String endTime;

  /// Converte para entidade.
  AvailableSlot toEntity() => AvailableSlot(startTime: startTime, endTime: endTime);
}
