import 'package:freezed_annotation/freezed_annotation.dart';

part 'available_slot.freezed.dart';

/// Horário livre na agenda de um profissional ("08:00"–"09:00").
@freezed
abstract class AvailableSlot with _$AvailableSlot {
  /// Cria o horário.
  const factory AvailableSlot({required String startTime, required String endTime}) = _AvailableSlot;

  const AvailableSlot._();

  /// Início aplicado a [day] no fuso local.
  DateTime startOn(DateTime day) {
    final parts = startTime.split(':');
    final hours = int.tryParse(parts.first) ?? 0;
    final minutes = parts.length > 1 ? int.tryParse(parts[1]) ?? 0 : 0;
    return DateTime(day.year, day.month, day.day, hours, minutes);
  }
}
