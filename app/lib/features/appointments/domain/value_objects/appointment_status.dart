/// Situação de uma consulta.
enum AppointmentStatus {
  /// Agendada.
  scheduled,

  /// Cancelada.
  cancelled;

  /// Converte o valor da API (ausente = agendada).
  static AppointmentStatus fromApi(String? value) =>
      value == 'cancelled' ? AppointmentStatus.cancelled : AppointmentStatus.scheduled;
}
