/// Papéis de usuário definidos pela API.
enum UserRole {
  /// Paciente (estudante).
  patient,

  /// Recepção.
  lobby,

  /// Estagiário (profissional em formação).
  trainee,

  /// Professor supervisor.
  professor,

  /// Coordenação.
  coordinator,

  /// Papel desconhecido.
  unknown;

  /// Converte o valor da API.
  static UserRole fromApi(String? value) =>
      UserRole.values.firstWhere((role) => role.name == value, orElse: () => UserRole.unknown);

  /// Se pode agendar consultas (estagiários não agendam).
  bool get canBookAppointments => this != UserRole.trainee && this != UserRole.unknown;
}
